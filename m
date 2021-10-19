From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: rename fetchzip -> fetchArchive
Date: Tue, 19 Oct 2021 12:08:02 +0000
Message-ID: <142204.c946656422@nixpkgs.nixlore.dev>
In-Reply-To: <142204@nixpkgs.nixlore.dev>
References: <142204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142204#issuecomment-946656422
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main issue I'm having with this is that this adds yet another way to access the same functionality multiple times (see the removal of stdenv.lib as another example where we got rid of that).

So my recommendation would be to rename all fetchzips to fetcharchive (or however you want to call it) and to add an alias in `aliases.nix` the other way around. This way we can get rid of it a couple of releases down the line.
