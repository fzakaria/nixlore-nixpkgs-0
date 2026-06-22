From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.trackers: init at 2.4.0
Date: Mon, 22 Jun 2026 21:15:23 +0000
Message-ID: <533195.rc3455488653@nixpkgs.nixlore.dev>
In-Reply-To: <533195.patch.db4c7a995dda@nixpkgs.nixlore.dev>
References: <533195@nixpkgs.nixlore.dev> <533195.patch.db4c7a995dda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533195#discussion_r3455488653
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/trackers/default.nix b/pkgs/development/python-modules/trackers/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  rich,
> +  requests,
> +}:
> +
> +buildPythonPackage (finalAttrs: {
> +  pname = "trackers";
> +  version = "2.4.0";
> +  pyproject = true;

```suggestion
  pyproject = true;
  __structuredAttrs = true;
```
