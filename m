From: "boltzmannrain" <boltzmannrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildBazelPackage: don't gzip deps tarball
Date: Sun, 08 Mar 2026 11:02:12 +0000
Message-ID: <497817.rc2901684083@nixpkgs.nixlore.dev>
In-Reply-To: <497817.patch.5517af77e556@nixpkgs.nixlore.dev>
References: <497817@nixpkgs.nixlore.dev> <497817.patch.5517af77e556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497817#discussion_r2901684083
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bant/package.nix b/pkgs/by-name/ba/bant/package.nix
> @@ -48,7 +48,7 @@ buildBazelPackage rec {
>      hash =
>        {
>          aarch64-linux = "sha256-aGfFbeosrWhNqiHV9ng59DeMZSGjaylPRfolxatauJE";

```suggestion
        aarch64-linux = "sha256-tIybI2EpTJI1N6kx02i8eI2y07uwXJknc/TudseaiHs=";
```
