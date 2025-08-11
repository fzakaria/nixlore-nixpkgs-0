From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ios-notif-forward: init at 0.1.1
Date: Mon, 11 Aug 2025 05:31:11 +0000
Message-ID: <432603.rc2265729833@nixpkgs.nixlore.dev>
In-Reply-To: <432603.patch.8d501722212d@nixpkgs.nixlore.dev>
References: <432603@nixpkgs.nixlore.dev> <432603.patch.8d501722212d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432603#discussion_r2265729833
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/io/ios-notif-forward/package.nix b/pkgs/by-name/io/ios-notif-forward/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +    description = "Forwards notifications from iOS devices over Bluetooth";
> +    homepage = "https://github.com/impiaaa/ios-notif-forward";
> +    license = lib.licenses.mit;
> +    platforms = lib.platforms.linux;
> +    mainProgram = pname;
> +    maintainers = with lib.maintainers; [ howtonotwin ];
> +  };
> +}

```suggestion
})
```
