From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pkgConfigCheckHook: init
Date: Wed, 14 Oct 2026 12:08:29 +0000
Message-ID: <573917.rc4270535620@nixpkgs.nixlore.dev>
In-Reply-To: <573917.patch.75888839a143@nixpkgs.nixlore.dev>
References: <573917@nixpkgs.nixlore.dev> <573917.patch.75888839a143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573917#discussion_r4270535620
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pk/pkgConfigCheckHook/pkgConfigCheckHook.sh b/pkgs/by-name/pk/pkgConfigCheckHook/pkgConfigCheckHook.sh
> @@ -0,0 +1,29 @@
> +# shellcheck shell=bash
> +
> +pkgConfigCheckHook() {
> +  if [[ -n "${pkgConfigModules[*]-}" ]]; then

if this hook is not included by default, does it make sense to support the empty case? That would make the hook one typo away from doing nothing.
