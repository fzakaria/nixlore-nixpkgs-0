From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graphify,tree-sitter-grammars.tree-sitter-objc: init
Date: Tue, 09 Jun 2026 23:53:00 +0000
Message-ID: <511402.rc3384558306@nixpkgs.nixlore.dev>
In-Reply-To: <511402.patch.75cbff956b7f@nixpkgs.nixlore.dev>
References: <511402@nixpkgs.nixlore.dev> <511402.patch.75cbff956b7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511402#discussion_r3384558306
X-GitHub-Login: SuperSandro2000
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

Should we not construct all out of all the other optional features?
