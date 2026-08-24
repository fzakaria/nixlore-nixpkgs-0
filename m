From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomecast: fix version
Date: Mon, 24 Aug 2026 16:59:41 +0000
Message-ID: <555547.rc3845663946@nixpkgs.nixlore.dev>
In-Reply-To: <555547.rc3844957228@nixpkgs.nixlore.dev>
References: <555547@nixpkgs.nixlore.dev> <555547.rc3844957228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555547#discussion_r3845663946
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnomecast/package.nix b/pkgs/by-name/gn/gnomecast/package.nix
> @@ -12,7 +12,7 @@
>  with python3Packages;
>  buildPythonApplication {
>    pname = "gnomecast";
> -  version = "unstable-2022-04-23";
> +  version = "0-unstable-2022-04-23";

Just to clarify- this *does* count as a project version?  I got some reviews on other PRs (not from you) that any GitHub repo without tags should be treated as `0` for the purpose of nix versioning, regardless of contents.
