From: "koibtw" <koibtw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jj-stack: init at 1.2.1
Date: Mon, 03 Nov 2025 12:20:57 +0000
Message-ID: <457754.rc2486294866@nixpkgs.nixlore.dev>
In-Reply-To: <457754.patch.ae69bf817d9f@nixpkgs.nixlore.dev>
References: <457754@nixpkgs.nixlore.dev> <457754.patch.ae69bf817d9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457754#discussion_r2486294866
X-GitHub-Login: koibtw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jj/jj-stack/package.nix b/pkgs/by-name/jj/jj-stack/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +buildNpmPackage rec {
> +  pname = "jj-stack";
> +  version = "1.2.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "keanemind";
> +    repo = pname;

```suggestion
    repo = "jj-stack";
```
see #277994
