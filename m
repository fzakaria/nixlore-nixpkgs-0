From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mojo-bin: init at 1.0.0
Date: Fri, 11 Sep 2026 07:18:52 +0000
Message-ID: <559250.rc3986794537@nixpkgs.nixlore.dev>
In-Reply-To: <559250.patch.4901f45984cc@nixpkgs.nixlore.dev>
References: <559250@nixpkgs.nixlore.dev> <559250.patch.4901f45984cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559250#discussion_r3986794537
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mojo-bin/package.nix b/pkgs/by-name/mo/mojo-bin/package.nix
> @@ -0,0 +1,201 @@
> [...]
> +      The prebuilt Linux toolchain requires an x86-64-v3 processor on x86_64,
> +      or an ARM Neoverse N1 processor or newer on aarch64. It includes the MAX
> +      core runtime needed for accelerator compilation, but not MAX's optional
> +      distributed multi-GPU SHMEM support.
> +    '';
> +    homepage = "https://www.modular.com/mojo";
> +    license = lib.licenses.unfree;
> +    maintainers = with lib.maintainers; [ samuela ];

Can you please add me as well?
