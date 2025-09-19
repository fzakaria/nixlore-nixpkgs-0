From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typr: init at 1.0.1.20
Date: Fri, 19 Sep 2025 11:41:53 +0000
Message-ID: <444295.rc2362622872@nixpkgs.nixlore.dev>
In-Reply-To: <444295.patch.1981a619ae76@nixpkgs.nixlore.dev>
References: <444295@nixpkgs.nixlore.dev> <444295.patch.1981a619ae76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444295#discussion_r2362622872
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typr/package.nix b/pkgs/by-name/ty/typr/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    chmod +x $out/bin/typr
> +  '';
> +
> +  doCheck = false;
> +
> +  meta = {
> +    homepage = "https://github.com/DriftingOtter/Typr";
> +    description = "Typr: Your Personal Typing Tutor. ";

```suggestion
    description = "Your Personal Typing Tutor";
```
