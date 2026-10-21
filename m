From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ss14-launcher: rename from space-station-14-launcher; fix `__structuredAttrs` typo & `makeWrapperArgs`
Date: Wed, 21 Oct 2026 12:39:19 +0000
Message-ID: <576621.rc4336880120@nixpkgs.nixlore.dev>
In-Reply-To: <576621.rc4336817898@nixpkgs.nixlore.dev>
References: <576621@nixpkgs.nixlore.dev> <576621.rc4336817898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576621#discussion_r4336880120
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ss/ss14/package.nix b/pkgs/by-name/ss/ss14/package.nix

As per [pkgs/README.md:434-451](https://github.com/NixOS/nixpkgs/blob/fe8ba523db4b06e75ec33674084ff4e8e0460ff4/pkgs/README.md?plain=1#L434-L451):
1. It should be identical to the upstream package name.
2. pname must not contain uppercase letters
3. New attribute names should be the same as pname.
