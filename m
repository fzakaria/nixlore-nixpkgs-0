From: "ungeskriptet" <ungeskriptet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _0xffff: init at 0.10
Date: Mon, 18 Aug 2025 04:54:03 +0000
Message-ID: <434440.rc2281294225@nixpkgs.nixlore.dev>
In-Reply-To: <434440.rc2281036819@nixpkgs.nixlore.dev>
References: <434440@nixpkgs.nixlore.dev> <434440.rc2281036819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434440#discussion_r2281294225
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/_0/_0xffff/package.nix b/pkgs/by-name/_0/_0xffff/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  buildInputs = [ libusb-compat-0_1 ];
> +
> +  installFlags = [
> +    "DESTDIR=$(out)"
> +    "PREFIX="
> +  ];
> +

Thanks, applied. I added versionCheckProgramArg to specify the right argument for the help message.
