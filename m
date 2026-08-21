From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastflix: init at 6.2.1
Date: Fri, 21 Aug 2026 20:19:02 +0000
Message-ID: <501444.rc3833401073@nixpkgs.nixlore.dev>
In-Reply-To: <501444.patch.a5410a3734dc@nixpkgs.nixlore.dev>
References: <501444@nixpkgs.nixlore.dev> <501444.patch.a5410a3734dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501444#discussion_r3833401073
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/reusables/default.nix b/pkgs/development/python-modules/reusables/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  };
> +
> +  build-system = [ setuptools ];
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  disabledTests = [
> +    # Requires optional rarfile dependency

We have that in nixpkgs
