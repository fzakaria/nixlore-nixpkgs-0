From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plum: init at 2.2.0
Date: Tue, 24 Nov 2026 12:50:07 +0000
Message-ID: <592489.rc4680215795@nixpkgs.nixlore.dev>
In-Reply-To: <592489.patch.fa730b9ddccb@nixpkgs.nixlore.dev>
References: <592489@nixpkgs.nixlore.dev> <592489.patch.fa730b9ddccb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592489#discussion_r4680215795
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plum/package.nix b/pkgs/by-name/pl/plum/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  fetchFromGitHub,
> +  versionCheckHook,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "plum";
> +  version = "2.2.0";
> +

strictDeps = true;
  __structuredAttrs = true;
