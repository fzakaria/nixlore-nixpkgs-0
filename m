From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soloist: init at 1.3.9
Date: Sun, 11 Oct 2026 00:08:41 +0000
Message-ID: <565860.rc4239672618@nixpkgs.nixlore.dev>
In-Reply-To: <565860.patch.ba6cfd01a05b@nixpkgs.nixlore.dev>
References: <565860@nixpkgs.nixlore.dev> <565860.patch.ba6cfd01a05b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565860#discussion_r4239672618
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/soloist/update.sh b/pkgs/by-name/so/soloist/update.sh
> @@ -0,0 +1,83 @@
> [...]
> +    exit 1
> +  fi
> +  releases[$system]="$(sed -nE 's/^## Release v([0-9.]+).*/\1/p' "$changelog" | head -n 1)"
> +  if [[ -z "${releases[$system]}" ]]; then
> +    echo "update.sh: could not parse a release version from $archive's CHANGELOG.md" >&2
> +    exit 1
> +  fi
> +done

Can't we get this from somewhere else?
