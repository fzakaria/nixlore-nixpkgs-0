From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noctalia-greeter: 1.0.0 -> 1.1.0
Date: Fri, 31 Jul 2026 16:57:32 +0000
Message-ID: <547713.rc3692056868@nixpkgs.nixlore.dev>
In-Reply-To: <547713.patch.22244cc6e9f3@nixpkgs.nixlore.dev>
References: <547713@nixpkgs.nixlore.dev> <547713.patch.22244cc6e9f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547713#discussion_r3692056868
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/noctalia-greeter/package.nix b/pkgs/by-name/no/noctalia-greeter/package.nix
> @@ -46,29 +62,33 @@ stdenv.mkDerivation (finalAttrs: {
>    ];
>  
>    buildInputs = [
> +    bashNonInteractive

```suggestion
    runtimeShell
```
Replace here as well, obviously
