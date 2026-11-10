From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dungeondraft: init at 1.2.0.1
Date: Tue, 10 Nov 2026 18:10:16 +0000
Message-ID: <584193.rc4528675083@nixpkgs.nixlore.dev>
In-Reply-To: <584193.patch.49584eabde9b@nixpkgs.nixlore.dev>
References: <584193@nixpkgs.nixlore.dev> <584193.patch.49584eabde9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584193#discussion_r4528675083
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/dungeondraft/package.nix b/pkgs/by-name/du/dungeondraft/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    dpkg
> +    makeWrapper
> +  ];
> +
> +  sourceRoot = ".";
> +  unpackCmd = "dpkg-deb -x $curSrc .";

If you have `dpkg` in nativeBuildInputs, then you don't need these.

```suggestion
```
