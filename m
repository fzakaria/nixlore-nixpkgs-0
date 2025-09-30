From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang-repl-kernel: init at unstable-2025-05-05
Date: Tue, 30 Sep 2025 11:50:52 +0000
Message-ID: <444390.rc2391103063@nixpkgs.nixlore.dev>
In-Reply-To: <444390.rc2373427152@nixpkgs.nixlore.dev>
References: <444390@nixpkgs.nixlore.dev> <444390.rc2373427152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444390#discussion_r2391103063
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/clang-repl-kernel/default.nix b/pkgs/development/python-modules/clang-repl-kernel/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +
> +  postInstall = ''
> +      # Nix-wrap will add PATH/PYTHONPATH automatically to Python scripts in $out/bin.
> +
> +      mkdir -p "$out/bin"
> +
> +      cat > "$out/bin/clang-repl-kernel-start" <<'SH'
> +    #!/usr/bin/env python3

Would you be more verbose about this comment? I didn't completely understand your idea.
