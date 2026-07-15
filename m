From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: add optional BrlAPI support
Date: Wed, 15 Jul 2026 11:38:35 +0000
Message-ID: <541371.rc3586887893@nixpkgs.nixlore.dev>
In-Reply-To: <541371.patch.a284c4b3f7ec@nixpkgs.nixlore.dev>
References: <541371@nixpkgs.nixlore.dev> <541371.patch.a284c4b3f7ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541371#discussion_r3586887893
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qe/qemu/package.nix b/pkgs/by-name/qe/qemu/package.nix
> @@ -99,6 +99,8 @@
>    capstone,
>    valgrindSupport ? false,
>    valgrind-light,
> +  brlttySupport ? true,

```suggestion
  brlttySupport ? !minimal,
```

Looks like this is how every other option does it.
