From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] qt5.qtwebengine: drop
Date: Sat, 25 Apr 2026 21:00:18 +0000
Message-ID: <480196.rc3142562246@nixpkgs.nixlore.dev>
In-Reply-To: <480196.patch.2cd131206771@nixpkgs.nixlore.dev>
References: <480196@nixpkgs.nixlore.dev> <480196.patch.2cd131206771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480196#discussion_r3142562246
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/psi-plus/default.nix b/pkgs/applications/networking/instant-messengers/psi-plus/default.nix
> @@ -39,7 +38,6 @@
>  assert builtins.elem (lib.toLower chatType) [
>    "basic" # Basic implementation, no web stuff involved
>    "webkit" # Legacy one, based on WebKit (see https://wiki.qt.io/Qt_WebKit)

Oh no… 🫣

(Not in scope here, but I sure hope we can drop this too. Looks like upstream might even have some Qt 6 support…)
