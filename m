From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gpgme2: init at 2.0.1; gpgmepp, gpgmepy: init at 2.0.0
Date: Sat, 06 Sep 2025 13:38:44 +0000
Message-ID: <434821.rc2327426202@nixpkgs.nixlore.dev>
In-Reply-To: <434821.patch.cde79953981e@nixpkgs.nixlore.dev>
References: <434821@nixpkgs.nixlore.dev> <434821.patch.cde79953981e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434821#discussion_r2327426202
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gpgme2/package.nix b/pkgs/by-name/gp/gpgme2/package.nix
> @@ -0,0 +1,116 @@
> [...]
> +
> +  passthru.tests = {
> +    python = python3.pkgs.gpgme;
> +    qt5 = libsForQt5.qgpgme;
> +    qt6 = qt6Packages.qgpgme;
> +  };
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
