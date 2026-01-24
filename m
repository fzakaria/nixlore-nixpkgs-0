From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] better-context: init at 1.0.51
Date: Sat, 24 Jan 2026 19:37:31 +0000
Message-ID: <482995.rc2724530202@nixpkgs.nixlore.dev>
In-Reply-To: <482995.patch.45ddf607791c@nixpkgs.nixlore.dev>
References: <482995@nixpkgs.nixlore.dev> <482995.patch.45ddf607791c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482995#discussion_r2724530202
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/better-context/package.nix b/pkgs/by-name/be/better-context/package.nix
> @@ -0,0 +1,163 @@
> [...]
> +}:
> +let
> +  pname = "better-context";
> +  version = "1.0.51";
> +
> +  src = fetchFromGitHub {
> +    owner = "davis7dotsh";
> +    repo = pname;

```suggestion
    repo = "better-context";
```
