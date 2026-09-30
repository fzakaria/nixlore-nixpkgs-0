From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/67] gtk-engine-murrine: drop with all themes
Date: Wed, 30 Sep 2026 02:13:22 +0000
Message-ID: <544598.c5902721577@nixpkgs.nixlore.dev>
In-Reply-To: <544598@nixpkgs.nixlore.dev>
References: <544598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544598#issuecomment-5902721577
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, I did as you requested and brought back all the GTK4 themes that were somewhat popular and are still maintained.

There are also a bunch of GTK3 themes that you deleted, but as evident by the fact that they are GTK3 only, these have not seen any recent activity. If there is any interest, I can return these as well once reviewers have made it through the current onslaught of packages.

I am still pretty taken by how careless this was, only a handful of the themes removed were actually GTK2 only. I am sure there would have been a better solution, e.g. it would have been easy enough to check the derivation output as GTK version compatibility can be identified by path.
