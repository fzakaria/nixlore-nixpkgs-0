From: "Bad3r" <Bad3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.wfuzz: fix Python 3.13 plugin breakage and add netaddr runtime dep
Date: Mon, 04 May 2026 19:57:05 +0000
Message-ID: <516508.rc3184129827@nixpkgs.nixlore.dev>
In-Reply-To: <516508.rc3182454999@nixpkgs.nixlore.dev>
References: <516508@nixpkgs.nixlore.dev> <516508.rc3182454999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516508#discussion_r3184129827
X-GitHub-Login: Bad3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wfuzz/default.nix b/pkgs/development/python-modules/wfuzz/default.nix
> @@ -79,7 +79,7 @@ buildPythonPackage (finalAttrs: {
>    '';
>  
>    meta = {
> -    changelog = "https://github.com/xmendez/wfuzz/releases/tag/${finalAttrs.src.tag}";
> +    changelog = "https://github.com/xmendez/wfuzz/releases/tag/v${finalAttrs.version}";

Done in [335d81bf74af](https://github.com/NixOS/nixpkgs/pull/516508/commits/335d81bf74af25114c97f5d003a466b91e2a84ac).
