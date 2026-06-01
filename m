From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sidguesser: init at 1.0.5
Date: Mon, 01 Jun 2026 15:53:12 +0000
Message-ID: <450402.rc3335446629@nixpkgs.nixlore.dev>
In-Reply-To: <450402.rc2596511082@nixpkgs.nixlore.dev>
References: <450402@nixpkgs.nixlore.dev> <450402.rc2596511082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450402#discussion_r3335446629
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sidguesser/package.nix b/pkgs/by-name/si/sidguesser/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  doInstallCheck = true;
> +
> +  meta = {
> +    description = "Guesses SIDs/instances against an Oracle database according to a predefined dictionary file";
> +    homepage = "https://www.kali.org/tools/sidguesser/";
> +    license = lib.licenses.gpl3;

it would be great if one could apply suggestions by amending the previous commit ...
