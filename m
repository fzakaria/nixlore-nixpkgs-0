From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uhhyou-plugins-juce: init at 0.1.0
Date: Tue, 28 Oct 2025 12:17:04 +0000
Message-ID: <456010.rc2469369272@nixpkgs.nixlore.dev>
In-Reply-To: <456010.patch.f6e5f353191a@nixpkgs.nixlore.dev>
References: <456010@nixpkgs.nixlore.dev> <456010.patch.f6e5f353191a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456010#discussion_r2469369272
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uh/uhhyou-plugins-juce/package.nix b/pkgs/by-name/uh/uhhyou-plugins-juce/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    homepage = "https://github.com/ryukau/UhhyouPluginsJuce";
> +    description = "A collection of VST3 effect plugins";
> +    license = [ lib.licenses.agpl3Only ];
> +    maintainers = [ lib.maintainers.magnetophon ];

```suggestion
    license = lib.licenses.agpl3Only;
    maintainers = with lib.maintainers; [ magnetophon ];
```
