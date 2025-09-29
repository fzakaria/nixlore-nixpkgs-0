From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.bloodhound-ce: init at 1.8.0
Date: Mon, 29 Sep 2025 01:36:08 +0000
Message-ID: <446861.rc2386497950@nixpkgs.nixlore.dev>
In-Reply-To: <446861.patch.1aea88a2a33b@nixpkgs.nixlore.dev>
References: <446861@nixpkgs.nixlore.dev> <446861.patch.1aea88a2a33b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446861#discussion_r2386497950
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/bloodhound-ce-python/package.nix b/pkgs/by-name/bl/bloodhound-ce-python/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  ];
> +
> +  # Module has no tests
> +  doCheck = false;
> +
> +  pythonImportsCheck = [ "bloodhound" ];
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
