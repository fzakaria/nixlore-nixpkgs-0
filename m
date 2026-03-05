From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.rocprof-trace-decoder: init at 0.1.7
Date: Thu, 05 Mar 2026 13:33:49 +0000
Message-ID: <496721.rc2890034859@nixpkgs.nixlore.dev>
In-Reply-To: <496721.patch.144e64eb7d08@nixpkgs.nixlore.dev>
References: <496721@nixpkgs.nixlore.dev> <496721.patch.144e64eb7d08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496721#discussion_r2890034859
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/rocprof-trace-decoder/default.nix b/pkgs/development/rocm-modules/rocprof-trace-decoder/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "ROCm";
> +    repo = "rocm-systems";
> +    # No tags (yet?)
> +    rev = "feeca99950c590e0b8228733405c4a1a10fa4773";
> +    hash = "sha256-gbNhJJckLGQPADqNvcESTyaHHZ4uxHvAPh/W3hCOs7o=";
> +  };

(untested)
```suggestion
    sparseCheckout = [ "projects/rocprof-trace-decoder" "shared" ];
  };
```
