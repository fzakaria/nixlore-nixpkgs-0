From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvx: init at 0-unstable-2026-10-04
Date: Thu, 29 Oct 2026 18:36:26 +0000
Message-ID: <570409.rc4416414312@nixpkgs.nixlore.dev>
In-Reply-To: <570409.patch.cbbe7d574ead@nixpkgs.nixlore.dev>
References: <570409@nixpkgs.nixlore.dev> <570409.patch.cbbe7d574ead@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570409#discussion_r4416414312
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nv/nvx/package.nix b/pkgs/by-name/nv/nvx/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +    src = re.sub(
> +        r"def openvmm_binary_path\(\) -> Path:.*?(?=\n\n@dataclass)",
> +        new_fn.rstrip(),
> +        src,
> +        flags=re.DOTALL,
> +    )
> +    path.write_text(src)
> +    PYEOF

Why do we not use a patch here?
