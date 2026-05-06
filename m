From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tests.eval: init
Date: Wed, 06 May 2026 11:30:55 +0000
Message-ID: <477760.rc3195069749@nixpkgs.nixlore.dev>
In-Reply-To: <477760.patch.17cb143b8e44@nixpkgs.nixlore.dev>
References: <477760@nixpkgs.nixlore.dev> <477760.patch.17cb143b8e44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477760#discussion_r3195069749
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/eval/default.nix b/pkgs/test/eval/default.nix

I don't think it's a good idea to change what `builtins.storeDir`. Is it because local-store doesn't work in the build sandbox?
