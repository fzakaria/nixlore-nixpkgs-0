From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bluesky-pds: rename from pds
Date: Tue, 19 Aug 2025 19:46:24 +0000
Message-ID: <434864.rc2286179384@nixpkgs.nixlore.dev>
In-Reply-To: <434864.patch.06ec782dbae9@nixpkgs.nixlore.dev>
References: <434864@nixpkgs.nixlore.dev> <434864.patch.06ec782dbae9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434864#discussion_r2286179384
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -1150,7 +1150,7 @@ in
>    parsedmarc = handleTest ./parsedmarc { };
>    password-option-override-ordering = runTest ./password-option-override-ordering.nix;
>    pdns-recursor = runTest ./pdns-recursor.nix;
> -  pds = runTest ./pds.nix;
> +  bluesky-pds = runTest ./bluesky-pds.nix;

This should be moved up to stay in alphabetical order
