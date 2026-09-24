From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libsecretspec: rename from secretspec-ffi; update to 0.21.0
Date: Thu, 24 Sep 2026 16:52:19 +0000
Message-ID: <566390.c5818414091@nixpkgs.nixlore.dev>
In-Reply-To: <566390@nixpkgs.nixlore.dev>
References: <566390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566390#issuecomment-5818414091
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> from the failed CI job:
> 
> ```
> - Attribute `pkgs.libsecretspec-resolver` is a new package with `strictDeps` unset or set to `false`.
>   Please enable `strictDeps = true;` in pkgs/by-name/li/libsecretspec-resolver/package.nix.
>  (https://github.com/NixOS/nixpkgs-vet/wiki/NPV-164)
> - Attribute `pkgs.libsecretspec-resolver` is a new package with `__structuredAttrs` unset or set to `false`.
>   Please enable `__structuredAttrs = true;` in pkgs/by-name/li/libsecretspec-resolver/package.nix.
>  (https://github.com/NixOS/nixpkgs-vet/wiki/NPV-166)
> This PR introduces additional instances of discouraged patterns as listed above. Please fix them before merging.
> ```
> 
> can you address those comments?

done!
