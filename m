From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildBazelPackage: don't gzip deps tarball
Date: Mon, 09 Mar 2026 15:24:54 +0000
Message-ID: <497817.c4024571901@nixpkgs.nixlore.dev>
In-Reply-To: <497817@nixpkgs.nixlore.dev>
References: <497817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497817#issuecomment-4024571901
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Q: how do I debug what references are in the fixed output derivations ? I am currently trying to see what happens if I update `perf_data_converter` to latest head (locally patching this PR first), and apparently something is picked up, but the error message by `nix-build` is 

```
error: fixed output derivation 'perf_data_converter-0-unstable-2026-02-24-deps.tar' is not allowed to refer to other store paths.
```

Is there a way to see _which_ 'other' store paths it discovered ?
