From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ariang-native: init at 1.3.14
Date: Mon, 21 Sep 2026 20:52:59 +0000
Message-ID: <562354.rc4066324680@nixpkgs.nixlore.dev>
In-Reply-To: <562354.patch.50beab5ec1c8@nixpkgs.nixlore.dev>
References: <562354@nixpkgs.nixlore.dev> <562354.patch.50beab5ec1c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562354#discussion_r4066324680
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/ariang-native/package.nix b/pkgs/by-name/ar/ariang-native/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +
> +  meta = {
> +    description = "A better aria2 desktop frontend than AriaNg, with all features of AriaNg and providing more features for desktop usage";
> +    homepage = "https://github.com/mayswind/AriaNg-Native";
> +    changelog = "https://github.com/mayswind/AriaNg-Native/releases/tag/${finalAttrs.version}";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ ProxyVT ];
> +    mainProgram = finalAttrs.pname;

```suggestion
    mainProgram = finalAttrs.pname;
    platforms = lib.platforms.linux;
```
