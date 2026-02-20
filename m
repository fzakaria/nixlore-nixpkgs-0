From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bilibili: build from source
Date: Fri, 20 Feb 2026 13:17:27 +0000
Message-ID: <490383.rc2833160073@nixpkgs.nixlore.dev>
In-Reply-To: <490383.patch.9579bf739971@nixpkgs.nixlore.dev>
References: <490383@nixpkgs.nixlore.dev> <490383.patch.9579bf739971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490383#discussion_r2833160073
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bilibili/package.nix b/pkgs/by-name/bi/bilibili/package.nix
> @@ -74,4 +187,4 @@ stdenv.mkDerivation {
>      sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];

```suggestion
    sourceProvenance = with lib.sourceTypes; [
        fromSource
        binaryNativeCode
   ];
```
I think it might be good to still mention that some parts are built from source. I don't know if this is required though, but applications like Wine do the same.
