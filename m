From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iceoryx2-cli: init at 0.10.0
Date: Wed, 30 Sep 2026 08:19:37 +0000
Message-ID: <568388.rc4142402157@nixpkgs.nixlore.dev>
In-Reply-To: <568388.patch.805cf81e8214@nixpkgs.nixlore.dev>
References: <568388@nixpkgs.nixlore.dev> <568388.patch.805cf81e8214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568388#discussion_r4142402157
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ic/iceoryx2-cli/package.nix b/pkgs/by-name/ic/iceoryx2-cli/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    longDescription = ''
> +      Command-line tools for interacting with systems built on
> +      [iceoryx2](https://iceoryx.io), a zero-copy and lock-free inter-process
> +      communication middleware.
> +    '';
> +    homepage = "https://github.com/eclipse-iceoryx/iceoryx2";
> +    maintainers = with lib.maintainers; [ shard7 ];
> +    license = with lib.licenses; [

```suggestion
    license = with lib.licenses; OR [
```
