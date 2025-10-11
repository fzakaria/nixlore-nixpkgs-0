From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] specify-cli: init at 0.0.19
Date: Sat, 11 Oct 2025 22:52:09 +0000
Message-ID: <451163.rc2423197999@nixpkgs.nixlore.dev>
In-Reply-To: <451163.r3327670668@nixpkgs.nixlore.dev>
References: <451163@nixpkgs.nixlore.dev> <451163.r3327670668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451163#discussion_r2423197999
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/specify-cli/default.nix b/pkgs/by-name/specify-cli/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "github";
> +    repo = "spec-kit";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-+eLUHriKTZutRRam78o5lXLqzXv5J3v9ElEDTHAS3X0=";
> +  };
> +
> +  nativeBuildInputs = with python3Packages; [

```suggestion
  build-system = with python3Packages; [
```
