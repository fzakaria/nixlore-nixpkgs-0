From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shutdown-or-switch: init at 1.1.3
Date: Fri, 03 Oct 2025 15:52:27 +0000
Message-ID: <447227.rc2402450879@nixpkgs.nixlore.dev>
In-Reply-To: <447227@nixpkgs.nixlore.dev>
References: <447227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447227#discussion_r2402450879
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shutdown_or_switch/package.nix b/pkgs/by-name/sh/shutdown_or_switch/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/share/plasma/plasmoids/
> +    cp -r $src/package $out/share/plasma/plasmoids/org.kde.plasma.shutdownorswitch
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/Davide-sd/shutdown_or_switch";
> +    description = "KDE Plasma widget to quickly access the shutdown options or switch user.";

```suggestion
    description = "KDE Plasma widget to quickly access the shutdown options or switch user";
```
