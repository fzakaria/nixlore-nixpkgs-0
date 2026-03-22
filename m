From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [25.11] capnproto: backport security fixes
Date: Sun, 22 Mar 2026 18:30:01 +0000
Message-ID: <500205.rc2971886420@nixpkgs.nixlore.dev>
In-Reply-To: <500205.patch.989aefc6c093@nixpkgs.nixlore.dev>
References: <500205@nixpkgs.nixlore.dev> <500205.patch.989aefc6c093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500205#discussion_r2971886420
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/capnproto/package.nix b/pkgs/by-name/ca/capnproto/package.nix
> @@ -48,6 +49,16 @@ clangStdenv.mkDerivation rec {
>      ./fix-libucontext.patch
>      # https://github.com/capnproto/capnproto/pull/2410
>      ./fix-libatomic.patch
> +    # https://github.com/capnproto/capnproto/commit/28731820130b3b06a658fa061cfc40a3917bceaa

```suggestion
    # Fix buffer overrun in async readMessage()
```
