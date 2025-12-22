From: "VincentVanlaer" <VincentVanlaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flang: update support and add flang-rt
Date: Mon, 22 Dec 2025 23:44:42 +0000
Message-ID: <452306.c3684560801@nixpkgs.nixlore.dev>
In-Reply-To: <452306@nixpkgs.nixlore.dev>
References: <452306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452306#issuecomment-3684560801
X-GitHub-Login: VincentVanlaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While trying this PR out, I ran into the following errors on basic compile commands:

```
flang-21: error: unknown argument: '-mno-omit-leaf-frame-pointer'
flang-21: error: unknown argument '-idirafter'; did you mean '-Xclang -idirafter'?
flang-21: error: unknown argument '-fmacro-prefix-map=/nix/store/zmhpzgw2vqj4b95n0xmwny87dny6ngmz-glibc-2.40-66-dev/include=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-glibc-2.40-66-dev/include'; did you mean '-Xclang -fmacro-prefix-map=/nix/store/zmhpzgw2vqj4b95n0xmwny87dny6ngmz-glibc-2.40-66-dev/include=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-glibc-2.40-66-dev/include'?
flang-21: error: unknown argument: '-nostdlibinc'
```

I applied this PR on unstable (`c6245e83d836d0433170a16eb185cefe0572f8b8`). Is this something you have come across? I am happy to share a reproducer if needed.
