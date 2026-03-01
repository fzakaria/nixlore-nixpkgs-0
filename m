From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/binfmt: Avoid adding to extra-sandbox-paths with fixBinary
Date: Sun, 01 Mar 2026 04:45:40 +0000
Message-ID: <494593.c3979092874@nixpkgs.nixlore.dev>
In-Reply-To: <494593@nixpkgs.nixlore.dev>
References: <494593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494593#issuecomment-3979092874
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I thought avoiding impurity as much as possible was obvious.

This PR isn't avoiding any impurity. But I guess it's a first step towards setting up binfmt_misc on builds where it is necessary only (and wiping it where it isn't?). That would be slick. :+1:
