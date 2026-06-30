From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] various: migrate to by-name
Date: Tue, 30 Jun 2026 19:38:45 +0000
Message-ID: <529731.rc3501385720@nixpkgs.nixlore.dev>
In-Reply-To: <529731.rc3381099454@nixpkgs.nixlore.dev>
References: <529731@nixpkgs.nixlore.dev> <529731.rc3381099454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529731#discussion_r3501385720
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spoofer-gui/package.nix b/pkgs/by-name/sp/spoofer-gui/package.nix
> @@ -0,0 +1,11 @@
> [...]
> +  ...
> +}@args:
> +
> +spoofer.override (
> +  {
> +    withGUI = true;
> +  }
> +  // removeAttrs args [ "spoofer" ]

@pbsds I'm a bit less certain now, see this comment: https://github.com/NixOS/nixpkgs/pull/529970#issuecomment-4715939199. I think it has it's use though, but shouldn't necessarily go everywhere.

I think this is due for some community consultation and I'll probably write up an issue on that soon-ish.
