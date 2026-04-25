From: "BonusPlay" <BonusPlay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beszel: fix testing compilation and darwin issues
Date: Sat, 25 Apr 2026 14:02:29 +0000
Message-ID: <513197.c4319773551@nixpkgs.nixlore.dev>
In-Reply-To: <513197@nixpkgs.nixlore.dev>
References: <513197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513197#issuecomment-4319773551
X-GitHub-Login: BonusPlay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A friend of mine has suggested following things instead of patching the code:
1) `__darwinAllowLocalNetworking = true;`
2) Add following tests to the exclusion:
```
skippedTests = [
      "TestCollectorStartHelpers"
      "TestConfigSyncWithTokens"
      "TestApiRoutesAuthentication"
      "TestNewGPUManager"
    ]
```
