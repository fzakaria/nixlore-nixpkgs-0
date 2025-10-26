From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/release-notes/rl-2511.section.md: Add note about changed powerpc64-linux glibc ELF ABI default
Date: Sun, 26 Oct 2025 09:53:10 +0000
Message-ID: <455549.rc2463590311@nixpkgs.nixlore.dev>
In-Reply-To: <455549.patch.56177afcb2d2@nixpkgs.nixlore.dev>
References: <455549@nixpkgs.nixlore.dev> <455549.patch.56177afcb2d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455549#discussion_r2463590311
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
> @@ -68,6 +68,9 @@
>  
>  - `base16-builder` node package has been removed due to lack of upstream maintenance.
>  
> +- The default glibc ELF ABI for the powerpc64-linux platform has been changed from ELFv2 back to ELFv1, due to the latter having less remaining issues when bootstrapping & building Nxipkgs packages on hardware.

```suggestion
- The default glibc ELF ABI for the powerpc64-linux platform has been changed from ELFv2 back to ELFv1, due to the latter having less remaining issues when bootstrapping & building Nixpkgs packages on hardware.
```
