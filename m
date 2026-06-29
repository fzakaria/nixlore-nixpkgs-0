From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hare: modified hook: added support for tools; hare-update: init at 0.26.0.0
Date: Mon, 29 Jun 2026 20:54:58 +0000
Message-ID: <536666.rc3494650805@nixpkgs.nixlore.dev>
In-Reply-To: <536666.r4595314675@nixpkgs.nixlore.dev>
References: <536666@nixpkgs.nixlore.dev> <536666.r4595314675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536666#discussion_r3494650805
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/haretoolshook/hare-tools-hook.sh b/pkgs/by-name/ha/haretoolshook/hare-tools-hook.sh
> @@ -0,0 +1,8 @@
> +addHareToolpath() {
> +  local -r toolpath="${1-}/libexec/hare"

Is this a standard path upstream? Or will this be a nixpkgs-standard?
