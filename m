From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: rename fetchzip -> fetchArchive
Date: Mon, 15 Nov 2021 16:37:45 +0000
Message-ID: <142204.c969092711@nixpkgs.nixlore.dev>
In-Reply-To: <142204@nixpkgs.nixlore.dev>
References: <142204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142204#issuecomment-969092711
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An alias is always a road to deprecation and removal: I don't think you propose carrying this indefinitely. So the backwards incompatible change needs to be discussed now.

Also it is one when evaluating with `config.allowAliases = false`.
