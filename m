From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] raccoin: init at 0.2.0
Date: Sun, 31 Aug 2025 17:49:33 +0000
Message-ID: <437949.rc2312564251@nixpkgs.nixlore.dev>
In-Reply-To: <437949.patch.aa3f01e9bb47@nixpkgs.nixlore.dev>
References: <437949@nixpkgs.nixlore.dev> <437949.patch.aa3f01e9bb47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437949#discussion_r2312564251
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/raccoin/package.nix b/pkgs/by-name/ra/raccoin/package.nix
> @@ -0,0 +1,105 @@
> [...]
> +  # deactivated tests by cargo as build sandbox does not have the necessary display
> +  # also no tests available yet – if true, checks may fail simply due to missing tests
> +  doCheck = false;
> +  # alternatively in case tests are added later on
> +  #doCheck = true;
> +  #checkPhase = ''
> +  #  cargo test --lib -- --nocapture
> +  #'';

```suggestion
  # upstream has no tests
  doCheck = false;
```
