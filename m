From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] audio-share: new module and package init a v0.3.4
Date: Mon, 06 Apr 2026 08:17:11 +0000
Message-ID: <506760.rc3038537940@nixpkgs.nixlore.dev>
In-Reply-To: <506760.patch.c5f5eb248436@nixpkgs.nixlore.dev>
References: <506760@nixpkgs.nixlore.dev> <506760.patch.c5f5eb248436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506760#discussion_r3038537940
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/audio-share/package.nix b/pkgs/by-name/au/audio-share/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    cp bin/as-cmd $out/bin/audio-share
> +    chmod +x $out/bin/audio-share
> +  '';
> +
> +  meta = with lib; {
> +    description = "Share Linux audio to an Android phone over the network";
> +    homepage = "https://github.com/mkckr0/audio-share";
> +    license = licenses.asl20;

```suggestion
    homepage = "https://github.com/mkckr0/audio-share";
    changelog = "https://github.com/mkckr0/audio-share/releases/tag/v${finalAttrs.version}";
    license = licenses.asl20;
```
edit: I forgot to add "v" in front of version :)
