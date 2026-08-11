From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] curl, curlFull, curlWithGnuTls: move to pkgs/by-name; curlFull: include c-ares support
Date: Tue, 11 Aug 2026 11:16:44 +0000
Message-ID: <550289.rc3757443621@nixpkgs.nixlore.dev>
In-Reply-To: <550289.rc3756164396@nixpkgs.nixlore.dev>
References: <550289@nixpkgs.nixlore.dev> <550289.rc3756164396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550289#discussion_r3757443621
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1891,28 +1891,6 @@ with pkgs;
>    # TODO: move to alias
>    cudatoolkit = cudaPackages.cudatoolkit;
>  
> -  curlFull = curl.override {
> -    ldapSupport = true;
> -    gsaslSupport = true;
> -    rtmpSupport = true;
> -    pslSupport = true;

Since `curl` already overrides `pslSupport = true;` and `curlFull` uses `curl` I deemed it not necessary, @doronbehar.
