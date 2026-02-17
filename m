From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] go,buildGoModule: 1.25 -> 1.26; go_1_24,buildGo124Module: remove
Date: Tue, 17 Feb 2026 21:19:07 +0000
Message-ID: <490142.rc2819136471@nixpkgs.nixlore.dev>
In-Reply-To: <490142.patch.c0750c033dff@nixpkgs.nixlore.dev>
References: <490142@nixpkgs.nixlore.dev> <490142.patch.c0750c033dff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490142#discussion_r2819136471
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/terraform-docs/package.nix b/pkgs/by-name/te/terraform-docs/package.nix
> @@ -4,13 +4,13 @@
>    # Build fails with Go 1.25, with the following error:
>    # 'vendor/golang.org/x/tools/internal/tokeninternal/tokeninternal.go:64:9: invalid array length -delta * delta (constant -256 of type int64)'
>    # Wait for upstream to update their vendored dependencies before unpinning.

Is this still true?
