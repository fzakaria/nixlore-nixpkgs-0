From: "mourogurt" <mourogurt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qtcreator: added function to compose package with plugins
Date: Sun, 19 Oct 2025 16:36:48 +0000
Message-ID: <438322.rc2443389521@nixpkgs.nixlore.dev>
In-Reply-To: <438322.rc2443296550@nixpkgs.nixlore.dev>
References: <438322@nixpkgs.nixlore.dev> <438322.rc2443296550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438322#discussion_r2443389521
X-GitHub-Login: mourogurt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/qtcreator.nix b/nixos/tests/qtcreator.nix
> @@ -0,0 +1,58 @@
> [...]
> +          start_all()
> +
> +          machine.wait_for_unit('graphical.target')
> +
> +          qtcreator_running.wait() # type: ignore[union-attr]
> +          with qtcreator_running: # type: ignore[union-attr]
> +              machine.wait_for_text('(Projects|Examples|Tutorials|Courses)')
> +              machine.screenshot('start_screen')

Remove QtC test completely.
