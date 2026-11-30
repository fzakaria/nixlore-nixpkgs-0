From: "Jerryx0709" <Jerryx0709@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moonwave: init at 1.4.2
Date: Mon, 30 Nov 2026 20:54:57 +0000
Message-ID: <588659.rc4745363415@nixpkgs.nixlore.dev>
In-Reply-To: <588659.rc4727892925@nixpkgs.nixlore.dev>
References: <588659@nixpkgs.nixlore.dev> <588659.rc4727892925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588659#discussion_r4745363415
X-GitHub-Login: Jerryx0709
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/moonwave/package.nix b/pkgs/by-name/mo/moonwave/package.nix
> @@ -0,0 +1,110 @@
> [...]
> +
> +    MakeCacheWritable(tempDir)'
> +      substituteInPlace src/prepareProject.ts \
> +        --replace-fail \
> +          'fs.copySync(ROOT_PATH, tempDir)' \
> +          'fs.copySync(ROOT_PATH, tempDir)
> +      MakeCacheWritable(tempDir)'
> +  '';

> maybe split this into a separate patch file instead of write it all here?

Yeah sure, just pushed the change.
