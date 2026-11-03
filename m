From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pkgConfigCheckHook: init
Date: Tue, 03 Nov 2026 14:46:49 +0000
Message-ID: <573917.rc4456241848@nixpkgs.nixlore.dev>
In-Reply-To: <573917.rc4455411332@nixpkgs.nixlore.dev>
References: <573917@nixpkgs.nixlore.dev> <573917.rc4455411332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573917#discussion_r4456241848
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/pkgConfigCheckHook.section.md b/doc/hooks/pkgConfigCheckHook.section.md
> @@ -0,0 +1,25 @@
> +# `pkgConfigCheckHook` {#pkgConfigCheckHook}
> +
> +This hook adds check to [`preInstallCheckHooks`](#ssec-installCheck-phase) that validates a package's `pkg-config` module(s).
> +
> +If this check fails, then the whole build will fail. A softer option is `testesr.hasPkgConfigModules`.

oops. thanks.
