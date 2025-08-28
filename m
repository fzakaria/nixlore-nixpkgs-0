From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] supernovas: init at 1.5.0
Date: Thu, 28 Aug 2025 02:57:54 +0000
Message-ID: <437400.rc2306018415@nixpkgs.nixlore.dev>
In-Reply-To: <437400.patch.b4aac7e404df@nixpkgs.nixlore.dev>
References: <437400@nixpkgs.nixlore.dev> <437400.patch.b4aac7e404df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437400#discussion_r2306018415
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/supernovas/package.nix b/pkgs/by-name/su/supernovas/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  version = "1.4.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "smithsonian";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-NkTcqsys+sZXXkkW8m0mT15uvSNfjkDWWsnxySermdY=";
> +  };

tag and hash are preferred

```suggestion
  src = fetchFromGitHub {
    owner = "smithsonian";
    repo = "supernovas";
    tag = "v${version}";
    hash = "sha256-NkTcqsys+sZXXkkW8m0mT15uvSNfjkDWWsnxySermdY=";
  };
```
