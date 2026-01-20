From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `update-from-overlay.py`: A cleaner bulk-update script
Date: Tue, 20 Jan 2026 07:39:09 +0000
Message-ID: <473079.rc2707134008@nixpkgs.nixlore.dev>
In-Reply-To: <473079.patch.a96110f1998e@nixpkgs.nixlore.dev>
References: <473079@nixpkgs.nixlore.dev> <473079.patch.a96110f1998e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473079#discussion_r2707134008
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.py b/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.py
> @@ -0,0 +1,203 @@
> [...]
> +        datestring = datetime.datetime.today().strftime('%Y-%m-%d')
> +        log.debug(f'Date string not provided, using {datestring}')
> +    else:
> +        log.debug(f'Date string was provided: {datestring}')
> +    attrs = ', '.join(nix_attributes)
> +    message = f'''{attrs}: Updated at {datestring} (from nix-community/emacs-overlay)
> +
> +Commit: {sha}

```suggestion
emacs-overlay commit: {sha}
```
