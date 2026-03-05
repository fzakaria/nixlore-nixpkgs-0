From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.rocprof-trace-decoder: init at 0.1.7
Date: Thu, 05 Mar 2026 13:32:58 +0000
Message-ID: <496721.rc2890030609@nixpkgs.nixlore.dev>
In-Reply-To: <496721.patch.144e64eb7d08@nixpkgs.nixlore.dev>
References: <496721@nixpkgs.nixlore.dev> <496721.patch.144e64eb7d08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496721#discussion_r2890030609
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/rocprof-trace-decoder/default.nix b/pkgs/development/rocm-modules/rocprof-trace-decoder/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "rocprof-trace-decoder";
> +  version = "0.1.7";
> +
> +  src = fetchFromGitHub {
> +    owner = "ROCm";
> +    repo = "rocm-systems";
> +    # No tags (yet?)

Can fix the version number and rev and add the update script next time there's a full ROCm release that includes it
