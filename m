From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lofreq: init at 2.1.5
Date: Mon, 25 Aug 2025 21:16:40 +0000
Message-ID: <436891.rc2299159995@nixpkgs.nixlore.dev>
In-Reply-To: <436891.patch.c706f92f875a@nixpkgs.nixlore.dev>
References: <436891@nixpkgs.nixlore.dev> <436891.patch.c706f92f875a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436891#discussion_r2299159995
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/lofreq/package.nix b/pkgs/by-name/lo/lofreq/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "lofreq";
> +  version = "2.1.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "CSB5";
> +    repo = pname;

- https://github.com/NixOS/nixpkgs/issues/277994
```suggestion
    repo = "lofreq";
```
