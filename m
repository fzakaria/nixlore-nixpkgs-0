From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] remarkable-remember: init at 1.8.2
Date: Thu, 12 Feb 2026 12:21:53 +0000
Message-ID: <489765.rc2798596918@nixpkgs.nixlore.dev>
In-Reply-To: <489765.patch.190dc84a8f9a@nixpkgs.nixlore.dev>
References: <489765@nixpkgs.nixlore.dev> <489765.patch.190dc84a8f9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489765#discussion_r2798596918
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/remarkable-remember/package.nix b/pkgs/by-name/re/remarkable-remember/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +buildDotnetModule rec {
> +  pname = "remarkable-remember";
> +  version = "1.8.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "ds160";
> +    repo = pname;

```suggestion
    repo = "remarkable-remember";
```
- #277994
