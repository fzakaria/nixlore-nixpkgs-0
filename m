From: "knl" <knl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed: Update meta.changelog url
Date: Tue, 28 Apr 2026 21:58:58 +0000
Message-ID: <514399.rc3157470950@nixpkgs.nixlore.dev>
In-Reply-To: <514399.rc3155168447@nixpkgs.nixlore.dev>
References: <514399@nixpkgs.nixlore.dev> <514399.rc3155168447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514399#discussion_r3157470950
X-GitHub-Login: knl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zed/package.nix b/pkgs/by-name/ze/zed/package.nix
> @@ -43,7 +43,7 @@ buildGoModule (finalAttrs: {
>    meta = {
>      description = "Novel data lake based on super-structured data";
>      homepage = "https://zed.brimdata.io";
> -    changelog = "https://github.com/brimdata/zed/blob/v${finalAttrs.version}/CHANGELOG.md";
> +    changelog = "https://github.com/${finalAttrs.src.owner}/${finalAttrs.src.repo}/blob/v${finalAttrs.version}/CHANGELOG.md";

@SuperSandro2000 I'm genuinely curious how that works. Is Github replacing `${finalAttrs.version}` with the actual version? I don't mind accepting the change, but would like to get a better understanding.
