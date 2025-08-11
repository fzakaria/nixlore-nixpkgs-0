From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ios-notif-forward: init at 0.1.1
Date: Mon, 11 Aug 2025 09:00:43 +0000
Message-ID: <432603.rc2266078703@nixpkgs.nixlore.dev>
In-Reply-To: <432603.patch.8d501722212d@nixpkgs.nixlore.dev>
References: <432603@nixpkgs.nixlore.dev> <432603.patch.8d501722212d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432603#discussion_r2266078703
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/io/ios-notif-forward/package.nix b/pkgs/by-name/io/ios-notif-forward/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +    install -D icon.svg $out/share/icons/hicolor/scalable/apps/${pname}.svg
> +  '';
> +  # Some changes in this file relative to upstream
> +  desktopItems = [
> +    (makeDesktopItem {
> +      name = pname;
> +      desktopName = "iOS Notification Forwarder"; # upstream sets Name=ios-notif-forward
> +      icon = pname;

```suggestion
      icon = "ios-notif-forward";
```
