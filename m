From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] haskellPackages: Enable __structuredAttrs by default
Date: Tue, 24 Nov 2026 13:38:32 +0000
Message-ID: <592570.rc4680779271@nixpkgs.nixlore.dev>
In-Reply-To: <592570@nixpkgs.nixlore.dev>
References: <592570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592570#discussion_r4680779271
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
> @@ -266,6 +258,9 @@
>  
>  - `buildPythonPackage` and `buildPythonApplication` now set `__structuredAttrs = true` by default. You can explicitly set `__structuredAttrs = false` in packages broken by this change.
>  
> +- Haskell builders like `haskellPackages.mkDerivation`, `callCabal2nix`, `callHackage` etc. now use structured attributes by default.

I'll try to take a more in-depth look later (though I won't be leaving a formal review approval in any case, that's up to the Haskell maintainers), but first nit: The 26.11 ship has sailed, so the release notes should probably go to `rl-2705.section.md`?
