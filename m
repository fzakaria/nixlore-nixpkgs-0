From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] resholve: fix finalAttrs compatibility
Date: Mon, 11 May 2026 21:31:40 +0000
Message-ID: <518513.rc3222272426@nixpkgs.nixlore.dev>
In-Reply-To: <518513.patch.2ced86238bcd@nixpkgs.nixlore.dev>
References: <518513@nixpkgs.nixlore.dev> <518513.patch.2ced86238bcd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518513#discussion_r3222272426
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/resholve/resholve-utils.nix b/pkgs/development/misc/resholve/resholve-utils.nix

We could decide if we want to reference `finalAttrs.passthru.unresholved` for `unresholved` attributes, but we could defer such discussion to a subsequent issue/PR.
