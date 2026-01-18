From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zapret2: init at 0.8.3
Date: Sun, 18 Jan 2026 18:05:39 +0000
Message-ID: <478977.rc2702609891@nixpkgs.nixlore.dev>
In-Reply-To: <478977.patch.84d4b1cc2bb0@nixpkgs.nixlore.dev>
References: <478977@nixpkgs.nixlore.dev> <478977.patch.84d4b1cc2bb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478977#discussion_r2702609891
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/za/zapret2/package.nix b/pkgs/by-name/za/zapret2/package.nix
> @@ -0,0 +1,145 @@
> [...]
> +
> +    # Install docs
> +    install -Dm644 docs/*.* -t $out/share/doc/zapret2/
> +    install -Dm644 docs/LICENSE.txt -T $out/share/licenses/zapret2/LICENSE
> +
> +    # Install main config
> +    install -Dm644 config.default -T $out/opt/zapret2/config
> +  '';

```suggestion
    runHook postInstall
  '';
```
