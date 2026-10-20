From: "charludo" <charludo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluxer-canary-bin: init at 2026.1113.44516
Date: Tue, 20 Oct 2026 17:58:43 +0000
Message-ID: <552820.rc4328391667@nixpkgs.nixlore.dev>
In-Reply-To: <552820.patch.1b95f1120af2@nixpkgs.nixlore.dev>
References: <552820@nixpkgs.nixlore.dev> <552820.patch.1b95f1120af2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552820#discussion_r4328391667
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fluxer-canary-bin/package.nix b/pkgs/by-name/fl/fluxer-canary-bin/package.nix
> @@ -0,0 +1,136 @@
> [...]
> +    export FLUXER_DISABLE_DESKTOP_FILE=1
> +  '';
> +
> +  # Three Exec= lines need rewriting, not one: the main entry uses AppRun, and
> +  # the open-settings and new-dm desktop actions both hardcode an /opt path
> +  # that does not exist here. --replace-fail rewrites every occurrence, so the
> +  # single /opt rule covers both actions.
> +  #

```suggestion
```
