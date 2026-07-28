From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aseprite: 1.3.17.2 -> 1.3.18.1
Date: Tue, 28 Jul 2026 14:58:56 +0000
Message-ID: <545631.rc3666634075@nixpkgs.nixlore.dev>
In-Reply-To: <545631.patch.df7e7b33f764@nixpkgs.nixlore.dev>
References: <545631@nixpkgs.nixlore.dev> <545631.patch.df7e7b33f764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545631#discussion_r3666634075
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/aseprite/update.sh b/pkgs/by-name/as/aseprite/update.sh
> @@ -0,0 +1,29 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p common-updater-scripts curl jq nix nix-update

```suggestion
#!nix-shell --pure -i bash -p common-updater-scripts curl cacert jq nix nix-update
```

does this work?
