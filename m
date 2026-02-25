From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ceres-solver: 2.1.0 -> 2.2.0, python3Packages.opensfm: update, cleanup
Date: Wed, 25 Feb 2026 16:24:28 +0000
Message-ID: <489592.rc2854044534@nixpkgs.nixlore.dev>
In-Reply-To: <489592.patch.2ea79917df87@nixpkgs.nixlore.dev>
References: <489592@nixpkgs.nixlore.dev> <489592.patch.2ea79917df87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489592#discussion_r2854044534
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opensfm/default.nix b/pkgs/development/python-modules/opensfm/default.nix
> @@ -69,82 +57,92 @@ buildPythonPackage rec {
> [...]
> +  postInstall = ''
> +    install -Dm755 bin/opensfm_main.py $out/bin/opensfm
> +    install -Dm755 bin/opensfm_run_all $out/bin/opensfm_run_all
> +  '';
>  
>    disabledTests = [
>      "test_run_all" # Matplotlib issues. Broken integration is less useless than a broken build
>      "test_match_candidates_from_metadata_bow" # flaky

```suggestion
```
