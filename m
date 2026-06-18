From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graphify,tree-sitter-grammars.tree-sitter-objc: init
Date: Thu, 18 Jun 2026 19:36:03 +0000
Message-ID: <511402.rc3438441346@nixpkgs.nixlore.dev>
In-Reply-To: <511402.rc3384558306@nixpkgs.nixlore.dev>
References: <511402@nixpkgs.nixlore.dev> <511402.rc3384558306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511402#discussion_r3438441346
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/graphify/package.nix b/pkgs/by-name/gr/graphify/package.nix
> @@ -0,0 +1,105 @@
> [...]
> +      tree-sitter-swift
> +      tree-sitter-typescript
> +      tree-sitter-verilog
> +      tree-sitter-zig
> +    ]);
> +
> +  optional-dependencies = with python3.pkgs; {
> +    all = [

ok. so i just removed it.
