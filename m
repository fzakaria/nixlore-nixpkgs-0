From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sncli: init at 0.4.4
Date: Sun, 03 Aug 2025 22:23:55 +0000
Message-ID: <427228.rc2250157716@nixpkgs.nixlore.dev>
In-Reply-To: <427228.patch.fd12678744fa@nixpkgs.nixlore.dev>
References: <427228@nixpkgs.nixlore.dev> <427228.patch.fd12678744fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427228#discussion_r2250157716
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/simperium3/default.nix b/pkgs/development/python-modules/simperium3/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  fetchPypi,
> +}:
> +buildPythonPackage rec {
> +  pname = "Simperium3";
> +  version = "0.1.5";
> +  pyproject = true;
> +
> +  src = fetchPypi {

```suggestion
  # No tags on the GitHub repo.
  src = fetchPypi {
```
It's better to explicitly add the reason why you are not using `fetchFromGitHub`.
