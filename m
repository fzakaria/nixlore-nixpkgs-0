From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] json-sort: init at 0.1.1
Date: Fri, 17 Apr 2026 12:04:49 +0000
Message-ID: <510842.rc3100101354@nixpkgs.nixlore.dev>
In-Reply-To: <510842.rc3099808364@nixpkgs.nixlore.dev>
References: <510842@nixpkgs.nixlore.dev> <510842.rc3099808364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510842#discussion_r3100101354
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/non-generated/vim2nix/src/addon-info.json b/pkgs/applications/editors/vim/plugins/non-generated/vim2nix/src/addon-info.json
> @@ -1 +1 @@
> -{'dependencies': {'vim-addon-manager': {}}}
> +{"dependencies": {"vim-addon-manager": {}}}

yes, that's why I added an extra commit. Basically I found this problem while running `json-sort` on `NixOS/nixpkgs` folder... and thought I could fix it within this PR. Let me know if you prefer to not having it here.
