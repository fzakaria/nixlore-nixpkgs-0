From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_=EF=BB=BFmusic-assistant:_2.9.4_->_2.9.6;_go-li?= =?utf-8?q?brespot:_init_at_0.7.4?=
Date: Thu, 02 Jul 2026 16:44:01 +0000
Message-ID: <537811.rc3514722287@nixpkgs.nixlore.dev>
In-Reply-To: <537811.patch.0a480f1316db@nixpkgs.nixlore.dev>
References: <537811@nixpkgs.nixlore.dev> <537811.patch.0a480f1316db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537811#discussion_r3514722287
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/go-librespot/package.nix b/pkgs/by-name/go/go-librespot/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +  postInstall = ''
> +    install -Dm755 $out/bin/daemon $out/bin/go-librespot
> +  '';
> +
> +  meta = {
> +    description = "Librespot daemon tailored for lazyspotify";
> +    mainProgram = "lazyspotify-librespot";

`lazyspotify-librespot` does not exist in the resulting `$out`. I think you mean `go-librespot`.

```suggestion
    mainProgram = "go-librespot";
```
