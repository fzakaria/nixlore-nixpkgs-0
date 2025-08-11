From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ios-notif-forward: init at 0.1.1
Date: Mon, 11 Aug 2025 07:56:52 +0000
Message-ID: <432603.rc2265950759@nixpkgs.nixlore.dev>
In-Reply-To: <432603.patch.8d501722212d@nixpkgs.nixlore.dev>
References: <432603@nixpkgs.nixlore.dev> <432603.patch.8d501722212d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432603#discussion_r2265950759
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/io/ios-notif-forward/package.nix b/pkgs/by-name/io/ios-notif-forward/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Forwards notifications from iOS devices over Bluetooth";
> +    homepage = "https://github.com/impiaaa/ios-notif-forward";
> +    license = lib.licenses.mit;
> +    platforms = lib.platforms.linux;
> +    mainProgram = pname;

```suggestion
    mainProgram = "ios-notif-forward";
```
do not rely on pname
