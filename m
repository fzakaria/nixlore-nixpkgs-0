From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] various: fix builds and unbreak on darwin
Date: Sun, 01 Nov 2026 18:04:01 +0000
Message-ID: <581583.rc4436755385@nixpkgs.nixlore.dev>
In-Reply-To: <581583.patch.2761b84c50a8@nixpkgs.nixlore.dev>
References: <581583@nixpkgs.nixlore.dev> <581583.patch.2761b84c50a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581583#discussion_r4436755385
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chrony/package.nix b/pkgs/by-name/ch/chrony/package.nix
> @@ -14,6 +14,7 @@
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "chrony";
>    version = "4.9";
> +  __darwinAllowLocalNetworking = true;

See above re: where this line goes.
