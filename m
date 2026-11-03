From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pkgConfigCheckHook: init
Date: Tue, 03 Nov 2026 13:38:31 +0000
Message-ID: <573917.rc4455411332@nixpkgs.nixlore.dev>
In-Reply-To: <573917.patch.efbb5cc99ed0@nixpkgs.nixlore.dev>
References: <573917@nixpkgs.nixlore.dev> <573917.patch.efbb5cc99ed0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573917#discussion_r4455411332
X-GitHub-Login: pbsds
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

```suggestion
If this check fails, then the whole build will fail. A softer option is `testers.hasPkgConfigModules`.
```
