From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cfait: init at 1.0.9
Date: Fri, 07 Aug 2026 00:52:07 +0000
Message-ID: <537252.rc3732706505@nixpkgs.nixlore.dev>
In-Reply-To: <537252.patch.f08319e3887a@nixpkgs.nixlore.dev>
References: <537252@nixpkgs.nixlore.dev> <537252.patch.f08319e3887a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537252#discussion_r3732706505
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cf/cfait/package.nix b/pkgs/by-name/cf/cfait/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +      # Remove TUI binary from GUI package to keep them separate
> +      rm $out/bin/cfait
> +    ''
> +  );
> +
> +  dontPatchELF = true;
> +
> +  doCheck = false; # Some checks fail on NixOS

Can you exclude only the tests that fail, instead of excluding all of them?
