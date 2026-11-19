From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.systems: warn on usage of mingw aliases
Date: Thu, 19 Nov 2026 15:59:49 +0000
Message-ID: <590502.rc4631373630@nixpkgs.nixlore.dev>
In-Reply-To: <590502@nixpkgs.nixlore.dev>
References: <590502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590502#discussion_r4631373630
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
> @@ -794,3 +792,5 @@ The above example can be migrated via the following structured code block:
>  - `services.photoprism` installations that are upgrading to version `260919-28c46a116` or later are advised to [migrate their library](https://docs.photoprism.app/user-guide/ai/face-recognition/#upgrading-an-existing-library) to take advantage of the newer face detection and embedding models. This can be done by using the `photoprism-manage` script.
>  
>  - `healthchecks` now natively supports `*_FILE` options for all secrets, and the prior package experienced breakage related to its manual handling of these secret files, so the manual process was removed and users will need to configure out-of-store secrets through conventional means (e.g. sops, agenix, etc.)
> +
> +- `pkgsCross.mingw32`, `pkgsCross.mingwW64`, `pkgsCross.ucrt64` & `pkgsCross.ucrtAarch64` aliases now warn about deprecation in the next release.

Wrong release notes.....
