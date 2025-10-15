From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.bloodhound-ce: init at 1.8.0
Date: Wed, 15 Oct 2025 14:12:50 +0000
Message-ID: <446861.rc2432732907@nixpkgs.nixlore.dev>
In-Reply-To: <446861.patch.1aea88a2a33b@nixpkgs.nixlore.dev>
References: <446861@nixpkgs.nixlore.dev> <446861.patch.1aea88a2a33b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446861#discussion_r2432732907
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/bloodhound-ce-python/package.nix b/pkgs/by-name/bl/bloodhound-ce-python/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    inherit version;
> +    pname = "bloodhound_ce";
> +    hash = "sha256-9mPWGB4qGrjenVeUgBFmLipHiA2MrKm4U2mn767ROnA=";
> +  };
> +
> +  nativeBuildInputs = with python3.pkgs; [ setuptools ];
> +
> +  propagatedBuildInputs = with python3.pkgs; [

```suggestion
  dependencies = with python3.pkgs; [
```
