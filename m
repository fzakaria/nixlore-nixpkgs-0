From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] limboole: init at 1.2
Date: Mon, 19 Oct 2026 17:23:47 +0000
Message-ID: <576007.rc4316760865@nixpkgs.nixlore.dev>
In-Reply-To: <576007.patch.74d8b00a1644@nixpkgs.nixlore.dev>
References: <576007@nixpkgs.nixlore.dev> <576007.patch.74d8b00a1644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576007#discussion_r4316760865
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/limboole/package.nix b/pkgs/by-name/li/limboole/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Satisfiability and validity checker for boolean formulas";
> +    homepage = "https://fmv.jku.at/limboole/";
> +    license = lib.licenses.mit;
> +    maintainers = [ ];

Would you be willing to maintain this package?  You don't have to be super experienced to do so.  We try not to add packages without a maintainer, but check [this](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md#how-to-become-a-maintainer) out if you're interested.
