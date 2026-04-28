From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] goose-cli: 1.28.0 -> 1.47.0; goose-desktop: init at 1.47.0
Date: Tue, 28 Apr 2026 23:14:56 +0000
Message-ID: <511735.rc3157764916@nixpkgs.nixlore.dev>
In-Reply-To: <511735@nixpkgs.nixlore.dev>
References: <511735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511735#discussion_r3157764916
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goose-cli/update/update.sh b/pkgs/by-name/go/goose-cli/update/update.sh
> @@ -0,0 +1,322 @@
> [...]
> +  "$v8_version" \
> +  "$archive_prefix" \
> +  "${rusty_hashes[x86_64-linux]}" \
> +  "${rusty_hashes[aarch64-linux]}" \
> +  "${rusty_hashes[x86_64-darwin]}" \
> +  "${rusty_hashes[aarch64-darwin]}"
> +
> +log "Update complete"

Instead of defining a bunch of functions that are only ever used once, we could just write the code out.
