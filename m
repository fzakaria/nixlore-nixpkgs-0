From: "blackheaven" <blackheaven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codegraph: fix node segfault
Date: Tue, 20 Oct 2026 18:44:49 +0000
Message-ID: <576488.rc4328866937@nixpkgs.nixlore.dev>
In-Reply-To: <576488.patch.05b51d2e09dc@nixpkgs.nixlore.dev>
References: <576488@nixpkgs.nixlore.dev> <576488.patch.05b51d2e09dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576488#discussion_r4328866937
X-GitHub-Login: blackheaven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codegraph/package.nix b/pkgs/by-name/co/codegraph/package.nix
> @@ -4,13 +4,11 @@
>    fetchurl,
>    autoPatchelfHook,
>    makeWrapper,
> +  nodejs_24,

```suggestion
  nodejs-slim,
```
