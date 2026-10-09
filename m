From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: withBreakingChanges requires rustSupport
Date: Fri, 09 Oct 2026 09:54:19 +0000
Message-ID: <572076.c6078590005@nixpkgs.nixlore.dev>
In-Reply-To: <572076@nixpkgs.nixlore.dev>
References: <572076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572076#issuecomment-6078590005
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As expected, no changes, since this is just defining an `override` option that isn't used anywhere within Nixpkgs.

## [`npb`](https://github.com/samestep/npb/tree/v1.1.3) · 39ad350a0602fa0a58a544344e3e9187526ea45c → d3e1e970479014ac4678f72ab3f01afa537320cb

Expand this for a reproducible command.
```sh
npb --base 39ad350a0602fa0a58a544344e3e9187526ea45c --head d3e1e970479014ac4678f72ab3f01afa537320cb -s x86_64-linux
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

No changes.
