From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] windscribe: init at 2.23.12
Date: Wed, 06 May 2026 23:33:11 +0000
Message-ID: <507477.rc3198127575@nixpkgs.nixlore.dev>
In-Reply-To: <507477.patch.1b45d07a431d@nixpkgs.nixlore.dev>
References: <507477@nixpkgs.nixlore.dev> <507477.patch.1b45d07a431d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507477#discussion_r3198127575
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/windscribe/package.nix b/pkgs/by-name/wi/windscribe/package.nix
> @@ -0,0 +1,204 @@
> [...]
> +      echo "Update the flake input and rebuild your system."
> +      exit 0
> +      EOF
> +      chmod +x $out/opt/windscribe/scripts/install-update
> +
> +      # Systemd unit (installed for reference; the NixOS module creates its own)
> +      mkdir -p $out/lib/systemd/system
> +      cp usr/lib/systemd/system/windscribe-helper.service $out/lib/systemd/system/

We can expand them via systemd.services which are than created as drop ins.
