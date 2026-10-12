From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: patch CVE-2026-108976
Date: Mon, 12 Oct 2026 20:21:39 +0000
Message-ID: <573262.rc4252002323@nixpkgs.nixlore.dev>
In-Reply-To: <573262.rc4251649579@nixpkgs.nixlore.dev>
References: <573262@nixpkgs.nixlore.dev> <573262.rc4251649579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573262#discussion_r4252002323
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/sources.nix b/pkgs/applications/editors/emacs/sources.nix
> @@ -112,6 +112,15 @@ in
>      rev = "emacs-31.1";
>      hash = "sha256-lFT5Vt49G17t/fRm5yppO5p9ui10I9JNJVaGO1GPZFI=";
>      patches = fetchpatch: [
> +      (fetchpatch {
> +        name = "CVE-2026-108976.patch";

> > We should also add this patch to Emacsen on 26.05.
> 
> Will you create PR for that?

I’ll happily do it tomorrow. Brain close to emergency shutdown.
If anybody wants it faster, feel free to snatch the patch from this one and bake into a PR.
