From: "leonklingele" <leonklingele@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] golangci-lint: 2.8.0 -> 2.9.0
Date: Wed, 11 Feb 2026 10:19:05 +0000
Message-ID: <489279.rc2792464177@nixpkgs.nixlore.dev>
In-Reply-To: <489279.patch.5658e3793ef1@nixpkgs.nixlore.dev>
References: <489279@nixpkgs.nixlore.dev> <489279.patch.5658e3793ef1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489279#discussion_r2792464177
X-GitHub-Login: leonklingele
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/golangci-lint/package.nix b/pkgs/by-name/go/golangci-lint/package.nix
> @@ -14,16 +14,16 @@
>  
>  buildGo125Module (finalAttrs: {

Shall we switch over to `buildGo126Module` already?
