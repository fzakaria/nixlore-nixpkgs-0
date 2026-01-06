From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sg-323: init at 1.0.1
Date: Tue, 06 Jan 2026 19:47:13 +0000
Message-ID: <477282.rc2666086177@nixpkgs.nixlore.dev>
In-Reply-To: <477282.rc2666046930@nixpkgs.nixlore.dev>
References: <477282@nixpkgs.nixlore.dev> <477282.rc2666046930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477282#discussion_r2666086177
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sg/sg-323/package.nix b/pkgs/by-name/sg/sg-323/package.nix
> @@ -0,0 +1,103 @@
> [...]
> +    fetchSubmodules = true;
> +    hash = "sha256-DvA9Y7eAG0pWLmHEZmJlo0JLU+0B4c8rlkX1bbVcnL8=";
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +    pkg-config
> +    # writableTmpDirAsHomeHook # fontconfig cache

Oh, sorry, my bad.
That was a leftover from the qdelay PR.
Gone now.
