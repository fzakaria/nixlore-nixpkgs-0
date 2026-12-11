From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: rename fetchzip -> fetchArchive
Date: Fri, 11 Dec 2026 08:55:31 +0000
Message-ID: <142204.rc4885424711@nixpkgs.nixlore.dev>
In-Reply-To: <142204.patch.ff251ce4a0db@nixpkgs.nixlore.dev>
References: <142204@nixpkgs.nixlore.dev> <142204.patch.ff251ce4a0db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142204#discussion_r4885424711
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -235,6 +235,7 @@ mapAliases ({
>    fastnlo = fastnlo_toolkit; # added 2021-04-24
>    fedora-coreos-config-transpiler = throw "fedora-coreos-config-transpiler has been renamed to 'butane'."; # added 2021-04-13
>    fetchFromGithub = throw "You meant fetchFromGitHub, with a capital H.";
> +  fetchzip = fetchArchive;

Add "added YYYY-MM-DD" comment?
