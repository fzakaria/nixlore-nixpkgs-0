From: "bcyran" <bcyran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btrsync: init at 0.3
Date: Wed, 28 Jan 2026 17:41:58 +0000
Message-ID: <484131.rc2737781147@nixpkgs.nixlore.dev>
In-Reply-To: <484131.rc2734504200@nixpkgs.nixlore.dev>
References: <484131@nixpkgs.nixlore.dev> <484131.rc2734504200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484131#discussion_r2737781147
X-GitHub-Login: bcyran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/btrsync/default.nix b/pkgs/development/python-modules/btrsync/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  propagatedBuildInputs = [ btrfs-progs ];
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  pythonImportsCheck = [ "btrsync" ];
> +
> +  passthru.updateScript = nix-update-script { };

I didn't know that, removed, thanks.
