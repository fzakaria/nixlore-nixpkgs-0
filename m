From: "kylemanna" <kylemanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.meshcore: 2.3.0 -> 2.3.14
Date: Sun, 20 Sep 2026 05:57:02 +0000
Message-ID: <531691.c5747988402@nixpkgs.nixlore.dev>
In-Reply-To: <531691@nixpkgs.nixlore.dev>
References: <531691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531691#issuecomment-5747988402
X-GitHub-Login: kylemanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated this PR to 2.3.14 and kept `fetchFromGitHub`: upstream again publishes [release tags](https://github.com/meshcore-dev/meshcore_py/releases/tag/v2.3.14), addressing the source-fetching concern.

A fresh Nix build of 2.3.14 passed all 192 tests without local patches or disabled tests. The PR now contains one update commit.

```
> nix log "$(nix path-info .#python3Packages.meshcore --derivation)" | rg 'passed|failed|error'
====================== 192 passed, 51 warnings in 14.40s =======================
```

Could you take another look?
