From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] patch-shebangs: optimize bash and add ANSI C implementation
Date: Mon, 02 Feb 2026 13:37:47 +0000
Message-ID: <482713.rc2754378980@nixpkgs.nixlore.dev>
In-Reply-To: <482713@nixpkgs.nixlore.dev>
References: <482713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482713#discussion_r2754378980
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/patch-shebangs/patch-shebangs.c b/pkgs/build-support/setup-hooks/patch-shebangs/patch-shebangs.c
> @@ -0,0 +1,248 @@
> +/*
> + * patch-shebangs: Rewrite script interpreter paths to Nix store paths

So where is this file being used now? I believe you forgot to commit some changes...
