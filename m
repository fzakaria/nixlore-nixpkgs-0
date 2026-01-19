From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `update-from-overlay.py`: A cleaner bulk-update script
Date: Mon, 19 Jan 2026 21:39:11 +0000
Message-ID: <473079.rc2706147419@nixpkgs.nixlore.dev>
In-Reply-To: <473079.rc2703995759@nixpkgs.nixlore.dev>
References: <473079@nixpkgs.nixlore.dev> <473079.rc2703995759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473079#discussion_r2706147419
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.py b/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.py
> @@ -0,0 +1,202 @@
> [...]
> +def main (argv = sys.argv):
> +    """The entry point.
> +
> +    Arguments:
> +    argv -- The argument list; default sys.argv.
> +    """
> +    parser = argparse.ArgumentParser(
> +        prog = argv[0],

Yes. Removing it.
