From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nemo-relay: init at 0.7.3
Date: Sun, 16 Aug 2026 13:32:50 +0000
Message-ID: <553322.rc3791861223@nixpkgs.nixlore.dev>
In-Reply-To: <553322.patch.c3e8a9ccb72f@nixpkgs.nixlore.dev>
References: <553322@nixpkgs.nixlore.dev> <553322.patch.c3e8a9ccb72f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553322#discussion_r3791861223
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nemo-relay/default.nix b/pkgs/development/python-modules/nemo-relay/default.nix
> @@ -0,0 +1,107 @@
> [...]
> +  rustPlatform,
> +  typing-extensions,
> +}:
> +
> +buildPythonPackage (finalAttrs: {
> +  pname = "nemo-relay";
> +  version = "0.7.3";
> +  pyproject = true;

```suggestion
  pyproject = true;
  __structuredAttrs = true;
```
