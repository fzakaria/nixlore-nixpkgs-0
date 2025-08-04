From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] honeyfetch: init at 1.5.0
Date: Mon, 04 Aug 2025 14:01:10 +0000
Message-ID: <430924.rc2251595281@nixpkgs.nixlore.dev>
In-Reply-To: <430924.rc2251565017@nixpkgs.nixlore.dev>
References: <430924@nixpkgs.nixlore.dev> <430924.rc2251565017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430924#discussion_r2251595281
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/honeyfetch/package.nix b/pkgs/by-name/ho/honeyfetch/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +    repo = "honeyfetch";
> +    tag = "v${finalAttrs.version}";
> +    sha256 = "sha256-lFp7L3tcqZ1jAL7V7tfUJDPKO2WCvMekUx+p12fNlcM=";
> +  };
> +
> +  cargoHash = "sha256-u+OF4ali7GoHktY8jihgqUQ+4kFuKQNbiaRUdOJrQfA=";
> +
> +  buildInputs = [libdrm];

https://github.com/NixOS/nixpkgs/actions/runs/16724281047/job/47335787899
