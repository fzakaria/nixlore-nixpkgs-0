From: "jaredmontoya" <jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `services.wyoming.piper.<name>.useCuda` uses unknown option `config.cudaSupport`
Date: Sat, 20 Sep 2025 10:55:06 +0000
Message-ID: <444597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444597
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enabling a `wyoming.piper` service fails with:
```
error: attribute 'cudaSupport' missing
       at /nix/store/wn3wblni1cm7plb1dvakqcmr31szqdgn-source/nixos/modules/services/home-automation/wyoming/piper.nix:106:27:
          105|                 type = bool;
          106|                 default = config.cudaSupport;
             |                           ^
          107|                 defaultText = literalExpression "config.cudaSupport";
```

`pkgs.config.cudaSupport` exists, but I am not sure if this is the correct solution.

@mweinelt

---
GitHub: https://github.com/NixOS/nixpkgs/issues/444597
