From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [release-25.11] python3Packages.gradio: mark insecure
Date: Tue, 07 Apr 2026 03:27:56 +0000
Message-ID: <500876.rc3042714470@nixpkgs.nixlore.dev>
In-Reply-To: <500876.patch.260c54597228@nixpkgs.nixlore.dev>
References: <500876@nixpkgs.nixlore.dev> <500876.patch.260c54597228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500876#discussion_r3042714470
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gradio/default.nix b/pkgs/development/python-modules/gradio/default.nix
> @@ -379,5 +379,11 @@ buildPythonPackage rec {
>      description = "Python library for easily interacting with trained machine learning models";
>      license = lib.licenses.asl20;
>      maintainers = with lib.maintainers; [ pbsds ];
> +    knownVulnerabilities = [
> +      "gradio v5 is unmaintained, upgrade to v6 on nixos-unstable"

I feel like this is incorrect way to use `knownVulnerabiliities` this is the wrong mechanism IMO.
