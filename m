From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xemu: 0.8.136 -> 0.8.139
Date: Sat, 28 Nov 2026 09:19:10 +0000
Message-ID: <590464.rc4726365664@nixpkgs.nixlore.dev>
In-Reply-To: <590464.rc4724275484@nixpkgs.nixlore.dev>
References: <590464@nixpkgs.nixlore.dev> <590464.rc4724275484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590464#discussion_r4726365664
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xe/xemu/dsp56300.nix b/pkgs/by-name/xe/xemu/dsp56300.nix
> @@ -0,0 +1,71 @@
> [...]
> +  rustPlatform,
> +  testers,
> +  versionCheckHook,
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "dsp56300";
> +  # No updateScript: xemu pins a specific version of this library (subprojects/dsp56300),

Agreed, that's one thing I wasn't sure about the best approach so I appreciate the feedback! Done.
