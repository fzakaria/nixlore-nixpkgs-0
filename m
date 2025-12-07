From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sidguesser: init at 1.0.5
Date: Sun, 07 Dec 2025 18:42:32 +0000
Message-ID: <450402.rc2596511082@nixpkgs.nixlore.dev>
In-Reply-To: <450402.patch.17ce8b4c1219@nixpkgs.nixlore.dev>
References: <450402@nixpkgs.nixlore.dev> <450402.patch.17ce8b4c1219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450402#discussion_r2596511082
X-GitHub-Login: fabaff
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

https://gitlab.com/kalilinux/packages/sidguesser/-/blob/kali/master/log.c?ref_type=heads#L7

```suggestion
    license = lib.licenses.gpl2Plus;
```
