From: "Felipe-9" <Felipe-9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gologin: init at 4.0.2
Date: Sun, 04 Jan 2026 21:34:08 +0000
Message-ID: <476954.rc2659942398@nixpkgs.nixlore.dev>
In-Reply-To: <476954.rc2659939890@nixpkgs.nixlore.dev>
References: <476954@nixpkgs.nixlore.dev> <476954.rc2659939890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476954#discussion_r2659942398
X-GitHub-Login: Felipe-9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gologin/package.nix b/pkgs/by-name/go/gologin/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  inherit pname version;
> +
> +  src = "${srcTar}/GoLogin-${version}";
> +
> +  meta = {
> +    description = "Anti-detect browser for managing multiple accounts on a single device.";
> +    homepage = "https://gologin.com/";
> +    mainProgram = pname;

Yeah you are right
> Always prefer using a hardcoded string (don't use pname, for example).
