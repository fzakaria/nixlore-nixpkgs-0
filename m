From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitcat: init at 2.0.2
Date: Fri, 17 Oct 2025 17:56:26 +0000
Message-ID: <452800.rc2440755412@nixpkgs.nixlore.dev>
In-Reply-To: <452800.patch.59b318bde936@nixpkgs.nixlore.dev>
References: <452800@nixpkgs.nixlore.dev> <452800.patch.59b318bde936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452800#discussion_r2440755412
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kitcat/default.nix b/pkgs/development/python-modules/kitcat/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  fetchFromGitHub,
> +  hatchling,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "kitcat";
> +  version = "1.2.1";
> +  format = "pyproject";

```suggestion
  pyproject = true;
```
