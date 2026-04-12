From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcitx5: fix updateScript
Date: Sun, 12 Apr 2026 21:41:04 +0000
Message-ID: <504332.rc3070210992@nixpkgs.nixlore.dev>
In-Reply-To: <504332.patch.b163ec7789cb@nixpkgs.nixlore.dev>
References: <504332@nixpkgs.nixlore.dev> <504332.patch.b163ec7789cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504332#discussion_r3070210992
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/fcitx5/update.py b/pkgs/tools/inputmethods/fcitx5/update.py
> @@ -23,21 +23,26 @@
> [...]
> +        "fcitx5-configtool",
> +        "fcitx5-qt",
> +        "fcitx5-unikey",
> +        ]
>  
> -def get_latest_tag(repo, owner=OWNER):
> +def get_latest_tag(repo, owner):
>      r = requests.get('https://api.github.com/repos/{}/{}/tags'.format(owner,repo))

This should use a GITHUB_TOKEN optionally
