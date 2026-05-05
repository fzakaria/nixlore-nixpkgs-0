From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] comfyui: init at 0.29.0; nixos/comfyui: init
Date: Tue, 05 May 2026 10:03:31 +0000
Message-ID: <515744.rc3187589043@nixpkgs.nixlore.dev>
In-Reply-To: <515744.patch.c7058321aa70@nixpkgs.nixlore.dev>
References: <515744@nixpkgs.nixlore.dev> <515744.patch.c7058321aa70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515744#discussion_r3187589043
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/comfyui/package.nix b/pkgs/by-name/co/comfyui/package.nix
> @@ -0,0 +1,140 @@
> [...]
> +        except:
> +            logging.error("Failed to create input directory")' \
> +        'for default_directory in (input_directory, custom_nodes_directory):
> +        if not os.path.exists(default_directory):
> +            try:
> +                os.makedirs(default_directory)
> +            except:
> +                logging.error(f"Failed to create {default_directory}")'

These replaces seem too large and brittle and should probably be a local `.patch` file
