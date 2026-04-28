From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cuda-bindings: support multiple versions of cudaPackages
Date: Tue, 28 Apr 2026 08:47:59 +0000
Message-ID: <514183.c4333715389@nixpkgs.nixlore.dev>
In-Reply-To: <514183@nixpkgs.nixlore.dev>
References: <514183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514183#issuecomment-4333715389
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
gaetan in 🌐 build02 in nixpkgs on  cuda-bindings [$⇕] took 2m38s
❮ nom-build -E 'with import ./. { config = { allowUnfree = true; cudaSupport = true; }; }; python313Packages.cuda-bindings.override { cudaPackages = cudaPackages_12_9; }'
Finished at 08:42:25 after 1s
/nix/store/x9h6lnbl5lyjiglgm5m12jlv0ccmmhdp-python3.13-cuda-bindings-12.9.1

gaetan in 🌐 build02 in nixpkgs on  cuda-bindings [$⇕]
❮ nom-build -E 'with import ./. { config = { allowUnfree = true; cudaSupport = true; }; }; python314Packages.cuda-bindings.override { cudaPackages = cudaPackages_13_0; }'
Finished at 08:42:32 after 1s
/nix/store/8nraijz3bkn9a7yj0g3bjbfw51sfinqr-python3.14-cuda-bindings-13.0.3

gaetan in 🌐 build02 in nixpkgs on  cuda-bindings [$⇕]
❮ nom-build -E 'with import ./. { config = { allowUnfree = true; cudaSupport = true; }; }; python313Packages.cuda-bindings.override { cudaPackages = cudaPackages_12_9; }'
Finished at 08:42:37 after 1s
/nix/store/x9h6lnbl5lyjiglgm5m12jlv0ccmmhdp-python3.13-cuda-bindings-12.9.1

gaetan in 🌐 build02 in nixpkgs on  cuda-bindings [$⇕]
❮ nom-build -E 'with import ./. { config = { allowUnfree = true; cudaSupport = true; }; }; python314Packages.cuda-bindings.override { cudaPackages = cudaPackages_12_9; }'
Finished at 08:42:43 after 1s
/nix/store/d0cwsgva96cjm2zh3dhfnv9pwab9ii0f-python3.14-cuda-bindings-12.9.1

gaetan in 🌐 build02 in nixpkgs on  cuda-bindings [$⇕]
❮ nom-build -E 'with import ./. { config = { allowUnfree = true; cudaSupport = true; }; }; python313Packages.cuda-bindings.override { cudaPackages = cudaPackages_13_0; }'
Finished at 08:42:53 after 1s
/nix/store/qn88iksin2cznh12lj2f9cn2670ddvj8-python3.13-cuda-bindings-13.0.3

gaetan in 🌐 build02 in nixpkgs on  cuda-bindings [$⇕]
❮ nom-build -E 'with import ./. { config = { allowUnfree = true; cudaSupport = true; }; }; python314Packages.cuda-bindings.override { cudaPackages = cudaPackages_13_0; }'
Finished at 08:43:09 after 1s
/nix/store/8nraijz3bkn9a7yj0g3bjbfw51sfinqr-python3.14-cuda-bindings-13.0.3

gaetan in 🌐 build02 in nixpkgs on  cuda-bindings [$⇕]
❮ nom-build -E 'with import ./. { config = { allowUnfree = true; cudaSupport = true; }; }; python313Packages.cuda-bindings.override { cudaPackages = cudaPackages_13_1; }'
Finished at 08:43:17 after 1s
/nix/store/4iwzxnwjaaizabzgpk92b82k8bx1j9xc-python3.13-cuda-bindings-13.1.1

gaetan in 🌐 build02 in nixpkgs on  cuda-bindings [$⇕]
❮ nom-build -E 'with import ./. { config = { allowUnfree = true; cudaSupport = true; }; }; python314Packages.cuda-bindings.override { cudaPackages = cudaPackages_13_1; }'
Finished at 08:46:50 after 1s
/nix/store/ajpidral71pi8yz1mxz6z35fx563waib-python3.14-cuda-bindings-13.1.1

gaetan in 🌐 build02 in nixpkgs on  cuda-bindings [$⇕]
❮ nom-build -E 'with import ./. { config = { allowUnfree = true; cudaSupport = true; }; }; python313Packages.cuda-bindings.override { cudaPackages = cudaPackages_13_2; }'
Finished at 08:47:26 after 1s
/nix/store/v64zh50q5kvjgwanid980ix369669845-python3.13-cuda-bindings-13.2.0

gaetan in 🌐 build02 in nixpkgs on  cuda-bindings [$⇕]
❮ nom-build -E 'with import ./. { config = { allowUnfree = true; cudaSupport = true; }; }; python314Packages.cuda-bindings.override { cudaPackages = cudaPackages_13_2; }'
Finished at 08:47:43 after 1s
/nix/store/m2qzq25jppbxh7w85gszbaik826p1pcv-python3.14-cuda-bindings-13.2.0
```
