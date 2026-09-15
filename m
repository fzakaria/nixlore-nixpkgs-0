From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] materia-theme: reinit without gtk-engine-murrine
Date: Tue, 15 Sep 2026 16:41:25 +0000
Message-ID: <556957.rc4018000655@nixpkgs.nixlore.dev>
In-Reply-To: <556957.patch.1ba816482b50@nixpkgs.nixlore.dev>
References: <556957@nixpkgs.nixlore.dev> <556957.patch.1ba816482b50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556957#discussion_r4018000655
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/materia-theme-transparent/package.nix b/pkgs/by-name/ma/materia-theme-transparent/package.nix
> @@ -21,6 +21,7 @@ materia-theme.overrideAttrs {
>      platforms = lib.platforms.all;
>      maintainers = [
>        lib.maintainers.corbinwunderlich

We can probablz drop corbinwunderlich here
