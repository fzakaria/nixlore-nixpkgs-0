From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] readest: increase pnpm fetch retries; switch to `fetcherVersion` 4
Date: Tue, 30 Jun 2026 05:48:36 +0000
Message-ID: <534337.c4840300694@nixpkgs.nixlore.dev>
In-Reply-To: <534337@nixpkgs.nixlore.dev>
References: <534337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534337#issuecomment-4840300694
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > That's odd. Does building `readest.passthru.tursoPluginDeps` normally without `nixpkgs-review` work? if it still fails, are you sure there aren't any local changes?
> 
> Yes, if I don't use `nixpkgs-review` and instead clone your fork and branch of this PR I can successfully build `readest.passthru.tursoPluginDeps`.

I don't know why that happens, but running a newer version of `nixpkgs-review` may fix the issue:

```shellSession
nix run 'github:Mic92/nixpkgs-review#nixpkgs-review' -- pr 534337
```
