From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krew: adopt modern best practices
Date: Sun, 15 Mar 2026 08:53:22 +0000
Message-ID: <480951.rc2936467314@nixpkgs.nixlore.dev>
In-Reply-To: <480951.patch.a6e25bb7b834@nixpkgs.nixlore.dev>
References: <480951@nixpkgs.nixlore.dev> <480951.patch.a6e25bb7b834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480951#discussion_r2936467314
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kr/krew/package.nix b/pkgs/by-name/kr/krew/package.nix
> @@ -23,16 +24,27 @@ buildGoModule rec {
>  
>    nativeBuildInputs = [ makeWrapper ];
>  
> +  ldflags = [
> +    "-s"
> +    "-w"

As far as I can see from recent discussions, removing `-w` is the latest practice: `https://github.com/NixOS/nixpkgs/issues/346380`

```suggestion
```
