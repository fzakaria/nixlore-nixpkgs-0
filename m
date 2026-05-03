From: "ssnoer" <ssnoer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.run-nvim: init at 2.0.0
Date: Sun, 03 May 2026 14:52:09 +0000
Message-ID: <515800.rc3178282166@nixpkgs.nixlore.dev>
In-Reply-To: <515800.rc3178243014@nixpkgs.nixlore.dev>
References: <515800@nixpkgs.nixlore.dev> <515800.rc3178243014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515800#discussion_r3178282166
X-GitHub-Login: ssnoer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -3899,6 +3899,13 @@ assertNoAdditions {
>      };
>    });
>  
> +  run-nvim = super.run-nvim.overrideAttrs {
> +    dependencies = [
> +      self.telescope-nvim
> +      self.plenary-nvim

Thanks for the help - I am learning a lot from this. I've resolved this in d2e2224
