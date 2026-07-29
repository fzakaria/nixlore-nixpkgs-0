From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode{,-desktop}: 1.18.4 -> 1.18.9
Date: Wed, 29 Jul 2026 06:14:21 +0000
Message-ID: <546440.rc3671500834@nixpkgs.nixlore.dev>
In-Reply-To: <546440.rc3668166160@nixpkgs.nixlore.dev>
References: <546440@nixpkgs.nixlore.dev> <546440.rc3668166160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546440#discussion_r3671500834
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix

```sh
 > codesign --verify --strict --verbose=4 result/bin/.opencode-wrapped
result/bin/.opencode-wrapped: valid on disk
result/bin/.opencode-wrapped: satisfies its Designated Requirement

 > codesign --verify --strict --verbose=4 result/bin/opencode
result/bin/opencode: valid on disk
result/bin/opencode: satisfies its Designated Requirement
```

my system:

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.5.0, macOS 26.5.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Lix, like Nix) 2.95.2
