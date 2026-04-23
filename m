From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs30: add a patch to fix upstream bug 80851
Date: Thu, 23 Apr 2026 15:49:16 +0000
Message-ID: <512745.rc3132059842@nixpkgs.nixlore.dev>
In-Reply-To: <512745.rc3131967477@nixpkgs.nixlore.dev>
References: <512745@nixpkgs.nixlore.dev> <512745.rc3131967477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512745#discussion_r3132059842
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/sources.nix b/pkgs/applications/editors/emacs/sources.nix
> @@ -111,6 +111,11 @@ in
>      rev = "emacs-30.2";
>      hash = "sha256-W2eZ+cNQhi/fMeRkwOqSKU7Vzvp43WUOpiwaLLNEXtg=";
>      patches = fetchpatch: [
> +      (fetchpatch {
> +        name = "fix-off-by-one-mistake-80851-CVE-2026-6861.patch";
> +        url = "https://github.com/emacs-mirror/emacs/commit/8f535370b9efbc91673b20c6987a5cae4f6dc562.patch";

Done.

For future reference, we have also https://github.com/emacsmirror/emacs, maintained by Jonas Bernoulli (@ tarsius) since 2016.
