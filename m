From: "bradfitz" <bradfitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailcat: init at 0.3.0
Date: Mon, 31 Aug 2026 04:05:59 +0000
Message-ID: <556808.rc3891628170@nixpkgs.nixlore.dev>
In-Reply-To: <556808.rc3889643708@nixpkgs.nixlore.dev>
References: <556808@nixpkgs.nixlore.dev> <556808.rc3889643708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556808#discussion_r3891628170
X-GitHub-Login: bradfitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tailcat/package.nix b/pkgs/by-name/ta/tailcat/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  __darwinAllowLocalNetworking = true;
> +
> +  subPackages = [ "cmd/tailcat" ];
> +
> +  ldflags = [
> +    "-s"
> +    "-w"

`tailcat` author here. This `-X main.version` on line 29 looks right to me (it's what we do elsewhere for release binaries) but I built this anyway to verify and it works and outputs the correct version.
