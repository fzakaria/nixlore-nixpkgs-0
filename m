From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] biff: rename to bttf, init at 0.1.4
Date: Wed, 10 Jun 2026 01:02:02 +0000
Message-ID: <525261.rc3384786248@nixpkgs.nixlore.dev>
In-Reply-To: <525261.patch.451f9f558e8a@nixpkgs.nixlore.dev>
References: <525261@nixpkgs.nixlore.dev> <525261.patch.451f9f558e8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525261#discussion_r3384786248
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bt/bttf/package.nix b/pkgs/by-name/bt/bttf/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  cargoHash = "sha256-afmzxV+rN2Cw1cQltsml4Z6NsP3E5FEf/VY9RRWE+uc=";
> +
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  doInstallCheck = true;
> +
> +  meta = {
> +    description = "Command line tool for datetime arithmetic, parsing, formatting and more. Replaces biff.";

```suggestion
    description = "Command line tool for datetime arithmetic, parsing, formatting and more. Replacment for biff";
```
