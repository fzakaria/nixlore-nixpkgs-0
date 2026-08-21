From: "BatteredBunny" <BatteredBunny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] windscribe: init at 2.23.12
Date: Fri, 21 Aug 2026 11:30:47 +0000
Message-ID: <507477.rc3829827051@nixpkgs.nixlore.dev>
In-Reply-To: <507477.patch.1b45d07a431d@nixpkgs.nixlore.dev>
References: <507477@nixpkgs.nixlore.dev> <507477.patch.1b45d07a431d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507477#discussion_r3829827051
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/windscribe/package.nix b/pkgs/by-name/wi/windscribe/package.nix
> @@ -0,0 +1,217 @@
> [...]
> +  '';
> +
> +  passthru.tests.windscribe = nixosTests.windscribe;
> +
> +  meta = with lib; {
> +    description = "Windscribe VPN client";
> +    homepage = "https://windscribe.com";
> +    license = licenses.gpl2;

```suggestion
    license = licenses.gpl2Only;
```
