From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] license-plist: init at 3.27.7
Date: Tue, 12 May 2026 11:25:07 +0000
Message-ID: <519335.rc3225967196@nixpkgs.nixlore.dev>
In-Reply-To: <519335.patch.9b556d8f14f8@nixpkgs.nixlore.dev>
References: <519335@nixpkgs.nixlore.dev> <519335.patch.9b556d8f14f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519335#discussion_r3225967196
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/license-plist/package.nix b/pkgs/by-name/li/license-plist/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  dontConfigure = true;
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dm755 license-plist $out/bin/license-plist
> +    install -Dm644 LICENSE $out/share/licenses/license-plist/LICENSE

This is not necessary as we already track licenses in `meta.license`.


```suggestion
```
