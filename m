From: "randoneering" <randoneering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] atuin-desktop: init at 0.1.3
Date: Wed, 08 Oct 2025 15:24:29 +0000
Message-ID: <448901.c3382093138@nixpkgs.nixlore.dev>
In-Reply-To: <448901@nixpkgs.nixlore.dev>
References: <448901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448901#issuecomment-3382093138
X-GitHub-Login: randoneering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was attempting to build on my work MacBook and ran into the following error during fixupPhase

```
Running phase: fixupPhase 

error: hash mismatch in fixed-output derivation '/nix/store/lwvgfnvmv8zxah4sc449w50rzgcw7hyi-atuin-desktop-pnpm-deps.drv': 

specified: sha256-y+WZF30R/+nvAVr50SWmMN5kfVb1kYiylAd1IBftoVA=

 got: sha256-qUu6dNJN/hORNnWObCktsrUpw3Fk0Mb2248TzVCJ1q4= 

error: 1 dependencies of derivation '/nix/store/5pj1asawx9ini2b2kwkfdnzcdac0gdk0-atuin-desktop-0.1.3.drv' failed to build
```

Swapped the hash values out for pnpm. Unfortunately my work's SSL inspection is making it hard to build some of the dependencies so I don't know if I'll be able to test this fully
