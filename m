From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/README: explain better why to use a `passthru.updateScript`
Date: Tue, 04 Aug 2026 22:39:29 +0000
Message-ID: <545903.rc3716672322@nixpkgs.nixlore.dev>
In-Reply-To: <545903.rc3685937855@nixpkgs.nixlore.dev>
References: <545903@nixpkgs.nixlore.dev> <545903.rc3685937855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545903#discussion_r3716672322
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -1052,10 +1048,65 @@ Furthermore each update script will be passed the following environment variable
> [...]
> +```nix
> +nix-update-script {
> +  extraArgs = [
> +    "--version-regex"
> +    "release-(.*)"
> +  ];
> +}
> +```

> Only `extraArgs` was described here, not `attrPath`.

Done!
