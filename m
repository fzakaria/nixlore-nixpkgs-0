From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sstorytime: init at 0-unstable-2026-08-12
Date: Tue, 04 Aug 2026 18:45:30 +0000
Message-ID: <548837.rc3715274093@nixpkgs.nixlore.dev>
In-Reply-To: <548837.rc3706630397@nixpkgs.nixlore.dev>
References: <548837@nixpkgs.nixlore.dev> <548837.rc3706630397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548837#discussion_r3715274093
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ss/sstorytime/package.nix b/pkgs/by-name/ss/sstorytime/package.nix
> @@ -0,0 +1,156 @@
> [...]
> +    repo = "SSTorytime";
> +    tag = finalAttrs.version;
> +    hash = "sha256-pw4uC91lqdRI3RP5c3lsfHDtf9KhTeGEV5I19RArWJE=";
> +  };
> +
> +  vendorHash = "sha256-lei5IG02QYSigHmLArlE7huDFVGoVMkw8DTEQeJWFX0=";
> +
> +  patches = [

I removed the patch as I am working on upstreaming some fixes
