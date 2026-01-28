From: "bcyran" <bcyran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btrsync: init at 0.3
Date: Wed, 28 Jan 2026 17:42:04 +0000
Message-ID: <484131.rc2737781403@nixpkgs.nixlore.dev>
In-Reply-To: <484131.rc2734504665@nixpkgs.nixlore.dev>
References: <484131@nixpkgs.nixlore.dev> <484131.rc2734504665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484131#discussion_r2737781403
X-GitHub-Login: bcyran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/btrsync/default.nix b/pkgs/development/python-modules/btrsync/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  pythonImportsCheck = [ "btrsync" ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "btrfs replication made easy";

Corrected.
