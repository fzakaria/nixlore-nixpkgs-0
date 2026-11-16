From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bloodhound-ce: 8.3.1 -> 9.9.0
Date: Mon, 16 Nov 2026 13:07:41 +0000
Message-ID: <582772.rc4586097299@nixpkgs.nixlore.dev>
In-Reply-To: <582772.patch.f6a51c43848d@nixpkgs.nixlore.dev>
References: <582772@nixpkgs.nixlore.dev> <582772.patch.f6a51c43848d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582772#discussion_r4586097299
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/bloodhound-ce/package.nix b/pkgs/by-name/bl/bloodhound-ce/package.nix
> @@ -1,45 +1,60 @@
> [...]
>    src = fetchFromGitHub {
>      owner = "SpecterOps";
>      repo = "BloodHound";
>      tag = "v${version}";
> -    hash = "sha256-mIoQkxUxv2BktFGSLKo5RVEF/7JByiyCWC2o9GWS9w4=";
> +    hash = "sha256-SP8KnnL5VhZLM+Uow1DofAt8tqulFB0OoH9VWFs0/K0=";
> +
> +    postFetch = ''

Couldn’t we put the patch in the `patches = []` with the substitute?
