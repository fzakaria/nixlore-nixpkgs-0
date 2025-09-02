From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] azure-cli: 2.75.0 -> 2.77.0
Date: Tue, 02 Sep 2025 16:10:15 +0000
Message-ID: <439522.rc2316560026@nixpkgs.nixlore.dev>
In-Reply-To: <439522.rc2316555582@nixpkgs.nixlore.dev>
References: <439522@nixpkgs.nixlore.dev> <439522.rc2316555582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439522#discussion_r2316560026
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/az/azure-cli/package.nix b/pkgs/by-name/az/azure-cli/package.nix
> @@ -9,6 +9,7 @@
>    installShellFiles,
>    python3,
>    writeShellScriptBin,
> +  symlinkJoin,

Thanks, did a test with it and forgot to clean up
