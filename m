From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.transformer-engine: init at 2.12
Date: Sat, 04 Apr 2026 11:43:15 +0000
Message-ID: <473703.c4186990510@nixpkgs.nixlore.dev>
In-Reply-To: <473703@nixpkgs.nixlore.dev>
References: <473703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473703#issuecomment-4186990510
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
gaetan in 🌐 build02 in nixpkgs on  transformer-engine [$] took 3m25s
❮ nom-build -E 'with import ./. { config = { allowUnfree = true; cudaSupport = true; }; }; python3Packages.transformer-engine.override { withPytorch = false; withJax = false; }'
Finished at 11:35:52 after 0s
/nix/store/vyqbvyyn4gj6jgfylcngblpaara5i0l6-python3.13-transformer-engine-2.12

gaetan in 🌐 build02 in nixpkgs on  transformer-engine [$]
❯ nom-build -E 'with import ./. { config = { allowUnfree = true; cudaSupport = true; }; }; python3Packages.transformer-engine.override { withPytorch = false; withJax = true; }'
Finished at 11:36:01 after 1s
/nix/store/wyksgfgzsp6hzz2xvrf58xw0pmwmnrls-python3.13-transformer-engine-2.12

gaetan in 🌐 build02 in nixpkgs on  transformer-engine [$]
❯ nom-build -E 'with import ./. { config = { allowUnfree = true; cudaSupport = true; }; }; python3Packages.transformer-engine.override { withPytorch = true; withJax = false; }'
Finished at 11:36:10 after 1s
/nix/store/plcdgqq2h6jdsqd7ba6p3ldi66pblg25-python3.13-transformer-engine-2.12

gaetan in 🌐 build02 in nixpkgs on  transformer-engine [$]
❯ nom-build -E 'with import ./. { config = { allowUnfree = true; cudaSupport = true; }; }; python3Packages.transformer-engine.override { withPytorch = true; withJax = true; }'
Finished at 11:36:17 after 1s
/nix/store/9yjf6jzgcnzrq3wwwcyspzgan09qza2j-python3.13-transformer-engine-2.12

gaetan in 🌐 build02 in nixpkgs on  transformer-engine [$]
❯ nom-build -E 'with import ./. { config = { allowUnfree = true; cudaSupport = true; }; }; python3Packages.transformer-engine.override { withNvshmem = true; }'
Finished at 11:41:46 after 1s
/nix/store/1kr5z4bgq656nvkjcmwvwfz3zch71lim-python3.13-transformer-engine-2.12

gaetan in 🌐 build02 in nixpkgs on  transformer-engine [$]
❯ nom-build -E 'with import ./. { config = { allowUnfree = true; cudaSupport = true; }; }; python3Packages.transformer-engine.override { withMpi = true; }'
Finished at 11:41:53 after 1s
/nix/store/wr8z7p8my2jy5jzzlhjgd85qg7j7wg2p-python3.13-transformer-engine-2.12
```
