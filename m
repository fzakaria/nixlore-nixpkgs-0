From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: allow overriding default ssh opts via environment
Date: Tue, 07 Jul 2026 11:40:58 +0000
Message-ID: <538973.rc3536088718@nixpkgs.nixlore.dev>
In-Reply-To: <538973.patch.8de14381defa@nixpkgs.nixlore.dev>
References: <538973@nixpkgs.nixlore.dev> <538973.patch.8de14381defa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538973#discussion_r3536088718
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py
> @@ -31,6 +31,21 @@
> [...]
> +    """Default ssh options appended after NIX_SSHOPTS.
> +
> +    NIXOS_REBUILD_SSH_DEFAULT_OPTS replaces the built-in connection
> +    sharing defaults, e.g. to reuse an externally managed ControlMaster
> +    and the port forwards attached to it. Set it to the empty string to
> +    fall back to the connection sharing configured in ssh_config, if
> +    any.
> +    """

```suggestion
    "Default ssh options appended after NIX_SSHOPTS."
```
