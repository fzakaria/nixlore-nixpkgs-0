From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] codex-acp: 0.9.2 -> 0.12.0
Date: Tue, 28 Apr 2026 23:05:18 +0000
Message-ID: <510691.rc3157730914@nixpkgs.nixlore.dev>
In-Reply-To: <510691.patch.5c8d88ee00c5@nixpkgs.nixlore.dev>
References: <510691@nixpkgs.nixlore.dev> <510691.patch.5c8d88ee00c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510691#discussion_r3157730914
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codex-acp/update.sh b/pkgs/by-name/co/codex-acp/update.sh
> @@ -0,0 +1,188 @@
> [...]
> +]
> +
> +for pattern, replacement, label in patterns:
> +    text, count = re.subn(pattern, replacement, text, count=1)
> +    if count != 1:
> +        raise SystemExit(f"Failed to update {label} in {path}")
> +
> +path.write_text(text)

Standard unix tools can do regex
