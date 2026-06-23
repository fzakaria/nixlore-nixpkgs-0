From: "ddogfoodd" <ddogfoodd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] readest: increase pnpm fetch retries; switch to `fetcherVersion` 4
Date: Tue, 23 Jun 2026 12:12:50 +0000
Message-ID: <534337.c4779055479@nixpkgs.nixlore.dev>
In-Reply-To: <534337@nixpkgs.nixlore.dev>
References: <534337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534337#issuecomment-4779055479
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's odd. Does building `readest.passthru.tursoPluginDeps` normally without `nixpkgs-review` work? if it still fails, are you sure there aren't any local changes?

Yes, if I don't use `nixpkgs-review` and instead clone your fork and branch of this PR I can successfully build `readest.passthru.tursoPluginDeps`.
