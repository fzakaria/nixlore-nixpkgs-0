From: "iwanb" <iwanb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nmstate: 2.2.57 -> 2.2.60
Date: Sun, 01 Mar 2026 08:52:58 +0000
Message-ID: <493123.rc2868671396@nixpkgs.nixlore.dev>
In-Reply-To: <493123.rc2867967418@nixpkgs.nixlore.dev>
References: <493123@nixpkgs.nixlore.dev> <493123.rc2867967418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493123#discussion_r2868671396
X-GitHub-Login: iwanb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nm/nmstate/update.py b/pkgs/by-name/nm/nmstate/update.py
> @@ -0,0 +1,77 @@
> [...]
> +def last_version():
> +    tag_name = fetch_json('https://api.github.com/repos/nmstate/nmstate/releases/latest')['tag_name']
> +    assert tag_name.startswith('v')
> +    return tag_name[1:]
> +
> +
> +def github_release(version: str):
> +    return fetch_json(f'https://api.github.com/repos/nmstate/nmstate/releases/tags/v{version}')

Added that (in `fetch_json`). There was another update in the meantime so bumped the version.
