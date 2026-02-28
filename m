From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `update-from-overlay.py`: A cleaner bulk-update script
Date: Sat, 28 Feb 2026 05:09:12 +0000
Message-ID: <473079.rc2867072837@nixpkgs.nixlore.dev>
In-Reply-To: <473079.patch.a96110f1998e@nixpkgs.nixlore.dev>
References: <473079@nixpkgs.nixlore.dev> <473079.patch.a96110f1998e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473079#discussion_r2867072837
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.py b/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.py
> @@ -0,0 +1,254 @@
> [...]
> +        '--commit',
> +        help = 'Commit to be fetched, in SHA format. If not specified, retrieve the master tip.',
> +        default = None
> +    )
> +    parser.add_argument(
> +        '--loglevel',
> +        help = 'Level of noisiness of logging messages. Values currently supported: INFO (default), DEBUG.',
> +        default = 'InFo'

`InFo` is a bit funny, what about `INFO` (or `info`)?
