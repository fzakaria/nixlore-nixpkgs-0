From: "charludo" <charludo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluxer-canary-bin: init at 2026.1113.44516
Date: Tue, 20 Oct 2026 17:55:04 +0000
Message-ID: <552820.rc4328352990@nixpkgs.nixlore.dev>
In-Reply-To: <552820.patch.1b95f1120af2@nixpkgs.nixlore.dev>
References: <552820@nixpkgs.nixlore.dev> <552820.patch.1b95f1120af2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552820#discussion_r4328352990
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fluxer-canary-bin/package.nix b/pkgs/by-name/fl/fluxer-canary-bin/package.nix
> @@ -0,0 +1,136 @@
> [...]
> +  version = "2026.1018.223341";
> +
> +  # Upstream publishes two desktop channels, stable and canary, out of the same
> +  # build pipeline: as of 2026-10-18 the two were cut three seconds apart, and
> +  # they ship distinct artifacts under distinct versions. This packages canary,
> +  # the pre-release channel, as discord-canary does for Discord. Stable belongs
> +  # in a separate fluxer-bin; see nixpkgs#490554.
> +  #

These kinds of comments are by and for LLMs, no need to leave them in. This is the canary package, it doesn't need to justify its - or another package's - existence.


```suggestion
```
