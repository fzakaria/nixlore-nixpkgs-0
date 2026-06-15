From: "0xferrous" <0xferrous@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] helium: init at 0.20.3
Date: Mon, 15 Jun 2026 13:04:43 +0000
Message-ID: <498572.c4708207591@nixpkgs.nixlore.dev>
In-Reply-To: <498572@nixpkgs.nixlore.dev>
References: <498572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498572#issuecomment-4708207591
X-GitHub-Login: 0xferrous
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried `nix shell github:Nytelife26/nixpkgs/helium/init#helium` and got hash mismatch for what i think is ublock:
```
      "src/third_party/ublock": {
        "url": "https://github.com/imputnet/uBlock/releases/download/1.71.0/uBlock0_1.71.0.chromium.zip",
        "hash": "sha256-N5dQG5CDxDHYdvE42KWUoT2TGSXEb3WHdhLS1UikaY4="
      },
``` 

```
error: hash mismatch in fixed-output derivation '/nix/store/6y1vj8nwn1rh4wqpx3j1f7w9csr4m26v-source.drv':
         specified: sha256-N5dQG5CDxDHYdvE42KWUoT2TGSXEb3WHdhLS1UikaY4=
            got:    sha256-LzcwZWmfFLFZ8uINo40jHZ7cMotPIHQzrsWDsujv8Jk=
error: Cannot build '/nix/store/3yiwg7lzpm6xaavnfhhsd8akxy0mv9fc-helium-unwrapped-149.0.7827.114.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/428pyrcgjvh14cfpci8a51ry7mmqpwg6-helium-unwrapped-149.0.7827.114
         /nix/store/f00pnpz62a8pk98z5a9yj6kgfb4wkw89-helium-unwrapped-149.0.7827.114-sandbox
error: Build failed due to failed dependency
error: Cannot build '/nix/store/ymisbpyhckyi98q9w272fw8jdw9xjx2d-helium-149.0.7827.114.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/8jqck14w8xa53pdznf4is6ckmaw5dcz9-helium-149.0.7827.114-sandbox
         /nix/store/ap97py9l3nwf9kv47g0py5ai110rn5lh-helium-149.0.7827.114
error: Build failed due to failed dependency
```
