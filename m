From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ariang-native: init at 1.3.14
Date: Mon, 21 Sep 2026 20:52:38 +0000
Message-ID: <562354.rc4066322129@nixpkgs.nixlore.dev>
In-Reply-To: <562354.patch.50beab5ec1c8@nixpkgs.nixlore.dev>
References: <562354@nixpkgs.nixlore.dev> <562354.patch.50beab5ec1c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562354#discussion_r4066322129
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/ariang-native/package.nix b/pkgs/by-name/ar/ariang-native/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +    makeWrapper ${electron}/bin/electron $out/bin/${pname} \
> +      --add-flags "$out/lib/node_modules/${pname}"
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "A better aria2 desktop frontend than AriaNg, with all features of AriaNg and providing more features for desktop usage";

```suggestion
    description = "Aria2 desktop frontend based on AriaNg with additional desktop features";
```
