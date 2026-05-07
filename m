From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] plover-lapwing-aio: init at 1.5.0
Date: Thu, 07 May 2026 12:35:56 +0000
Message-ID: <517588.rc3201437779@nixpkgs.nixlore.dev>
In-Reply-To: <517588.patch.43e6dae8a036@nixpkgs.nixlore.dev>
References: <517588@nixpkgs.nixlore.dev> <517588.patch.43e6dae8a036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517588#discussion_r3201437779
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/plover-dict-commands/default.nix b/pkgs/development/python-modules/plover-dict-commands/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +              previousAttrs.urls
> +              ++ (map (
> +                url: "${dirOf url}/${lib.replaceString pname underscoredPname (baseNameOf url)}"
> +              ) previousAttrs.urls)
> +            else
> +              previousAttrs.urls;
> +        }
> +      );

~~Again, is there no git repository we can build from source with? If there isn't, again, `sourceProvenance` needs updating.~~

Found https://github.com/KoiOates/plover_dict_commands
