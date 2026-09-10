From: "BohdanTkachenko" <BohdanTkachenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] antigravity-hub: init at 2.12.2
Date: Thu, 10 Sep 2026 02:05:14 +0000
Message-ID: <524225.rc3974815775@nixpkgs.nixlore.dev>
In-Reply-To: <524225.rc3786361330@nixpkgs.nixlore.dev>
References: <524225@nixpkgs.nixlore.dev> <524225.rc3786361330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524225#discussion_r3974815775
X-GitHub-Login: BohdanTkachenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/antigravity-hub/update.sh b/pkgs/by-name/an/antigravity-hub/update.sh
> @@ -0,0 +1,110 @@
> [...]
> +
> +    if [[ -z "$ver" || -z "$exec_id" ]]; then
> +        echo "Error: Failed to parse version or execution ID from $manifest_url" >&2
> +        exit 1
> +    fi
> +
> +    echo "$ver" "$exec_id"
> +}

Rewritten along those lines; the whole script is 31 lines now.
