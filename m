From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] {gcc9,gcc10,gcc11,gcc12}: drop
Date: Tue, 19 Aug 2025 20:13:30 +0000
Message-ID: <435019.c3202084332@nixpkgs.nixlore.dev>
In-Reply-To: <435019@nixpkgs.nixlore.dev>
References: <435019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435019#issuecomment-3202084332
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

eval is a bit sad aroubd `bazel_5`, otherwise the changes' intent is great \o/:

```
       >        … while calling anonymous lambda
       >          at /nix/store/waspkqpk8n52s1kff60a7myr89sgnrgb-source/pkgs/development/tools/build-managers/bazel/bazel_5/default.nix:1:1:
       >             1| {
       >              | ^
       >             2|   stdenv,
       >
       >        error: undefined variable 'gcc12Stdenv'
```
