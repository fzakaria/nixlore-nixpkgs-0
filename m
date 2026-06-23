From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] orca-slicer: 2.3.2 -> 2.4.0
Date: Tue, 23 Jun 2026 07:25:57 +0000
Message-ID: <534163.rc3457808428@nixpkgs.nixlore.dev>
In-Reply-To: <534163.rc3452253609@nixpkgs.nixlore.dev>
References: <534163@nixpkgs.nixlore.dev> <534163.rc3452253609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534163#discussion_r3457808428
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/orca-slicer/package.nix b/pkgs/by-name/or/orca-slicer/package.nix
> @@ -132,11 +131,11 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      # The changeset from https://github.com/OrcaSlicer/OrcaSlicer/pull/7650, can be removed when that PR gets merged
>      # Allows disabling the update nag screen
> -    (fetchpatch {
> -      name = "pr-7650-configurable-update-check.patch";
> -      url = "https://github.com/OrcaSlicer/OrcaSlicer/commit/d10a06ae11089cd1f63705e87f558e9392f7a167.patch";
> -      hash = "sha256-t4own5AwPsLYBsGA15id5IH1ngM0NSuWdFsrxMRXmTk=";
> -    })
> +    #(fetchpatch {

Hi,

I am waiting for a rebase of this patch.

Best Regards
