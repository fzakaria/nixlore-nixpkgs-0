From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yaziPlugins: update on 2026-01-16
Date: Fri, 16 Jan 2026 17:03:00 +0000
Message-ID: <480748.rc2699287256@nixpkgs.nixlore.dev>
In-Reply-To: <480748.rc2699272838@nixpkgs.nixlore.dev>
References: <480748@nixpkgs.nixlore.dev> <480748.rc2699272838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480748#discussion_r2699287256
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yazi/plugins/mime-ext/default.nix b/pkgs/by-name/ya/yazi/plugins/mime-ext/default.nix
> @@ -5,13 +5,13 @@
> [...]
> +  version = "0-unstable-2026-01-12";
>  
>    src = fetchFromGitHub {
>      owner = "yazi-rs";
>      repo = "plugins";
> -    rev = "68f7d4898c19dcf50beda251f8143992c3e8371f";
> -    hash = "sha256-6iA/C0dzbLPkEDbdEs8oAnVfG6W+L8/dYyjTuO5euOw=";
> +    rev = "75f6f7276fadf306597c2d2b4e264335fa0937cf";

Ah, yes. I see [how this is done](https://github.com/NixOS/nixpkgs/blob/c32d8f7fadb382efa9e2e778f8dd4111e8ebd244/pkgs/by-name/ya/yazi/plugins/update.py#L102-L104).
