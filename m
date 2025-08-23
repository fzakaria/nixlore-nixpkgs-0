From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ciderpress2: init at 1.1.0
Date: Sat, 23 Aug 2025 18:32:36 +0000
Message-ID: <436246.rc2296255733@nixpkgs.nixlore.dev>
In-Reply-To: <436246.rc2296249179@nixpkgs.nixlore.dev>
References: <436246@nixpkgs.nixlore.dev> <436246.rc2296249179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436246#discussion_r2296255733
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

> I guess `nix develop --command treefmt` - maybe should be added to the PR checklist.

It's on the contributing guide though, the PR checklist is just to give it a quick look
[CONTRIBUTING.md Formatting](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#formatting)
