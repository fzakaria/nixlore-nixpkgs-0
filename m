From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pandora-launcher: init at 5.2.2
Date: Thu, 16 Apr 2026 09:56:03 +0000
Message-ID: <510425.rc3092327396@nixpkgs.nixlore.dev>
In-Reply-To: <510425.patch.0d4d32f1481a@nixpkgs.nixlore.dev>
References: <510425@nixpkgs.nixlore.dev> <510425.patch.0d4d32f1481a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510425#discussion_r3092327396
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pandora-launcher-unwrapped/package.nix b/pkgs/by-name/pa/pandora-launcher-unwrapped/package.nix
> @@ -0,0 +1,100 @@
> [...]
> +    install -Dm444 package/windows_icons/icon_256x256.png $out/share/icons/hicolor/256x256/apps/pandora_launcher.png
> +  '';
> +
> +  meta = {
> +    description = "Minecraft launcher that balances ease-of-use with powerful instance management features";
> +    homepage = "https://github.com/Moulberry/PandoraLauncher";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ dtomvan ];

```suggestion
    maintainers = with lib.maintainers; [ dtomvan eveeifyeve ];
```

Ref: https://github.com/NixOS/nixpkgs/pull/479811#issuecomment-4259098648
