From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `update-from-overlay.py`: A cleaner bulk-update script
Date: Sat, 28 Feb 2026 13:17:05 +0000
Message-ID: <473079.rc2867464784@nixpkgs.nixlore.dev>
In-Reply-To: <473079.patch.a96110f1998e@nixpkgs.nixlore.dev>
References: <473079@nixpkgs.nixlore.dev> <473079.patch.a96110f1998e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473079#discussion_r2867464784
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.py b/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.py
> @@ -0,0 +1,254 @@
> [...]
> +    '''Return a getopt-style parser for command-line arguments.'''
> +    parser = argparse.ArgumentParser(
> +        description = 'Fetch and commit Elisp package sets from nix-community/emacs-overlay',
> +    )
> +    parser.add_argument(
> +        '--commit',
> +        help = 'Commit to be fetched, in SHA format. If not specified, retrieve the master tip.',
> +        default = None

```suggestion
```

nit: it's the default
