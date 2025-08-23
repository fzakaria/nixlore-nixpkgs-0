From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ciderpress2: init at 1.1.0
Date: Sat, 23 Aug 2025 18:27:00 +0000
Message-ID: <436246.rc2296254240@nixpkgs.nixlore.dev>
In-Reply-To: <436246.rc2296249179@nixpkgs.nixlore.dev>
References: <436246@nixpkgs.nixlore.dev> <436246.rc2296249179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436246#discussion_r2296254240
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ci/ciderpress2/package.nix b/pkgs/by-name/ci/ciderpress2/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    export DOTNET_NOLOGO=1
> +  '';
> +
> +  meta = {
> +    description = "File archive utility for Apple II disk images and file archives";
> +    longDescription = ''
> +      CiderPress 2 is a file archive utility for Apple II disk images and file 
> +      archives. It can extract files from disk images and file archives, and

> Some files are not properly formatted
> Please format them by going to the Nixpkgs root directory and running one of:
>   nix-shell --run treefmt
>   nix develop --command treefmt
>   nix fmt
