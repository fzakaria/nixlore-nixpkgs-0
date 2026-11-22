From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh-stack: don't override entire fixupPhase
Date: Sun, 22 Nov 2026 21:48:29 +0000
Message-ID: <591867.c7086328847@nixpkgs.nixlore.dev>
In-Reply-To: <591867@nixpkgs.nixlore.dev>
References: <591867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591867#issuecomment-7086328847
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.2.1) · 93a9ed0a866099a230ed5146a5bb7d16fd5c9b14 → 89fcbb3c6c4636a5c9f61bb7c264af94107b4364

Expand this for a reproducible command.
```sh
npb --base 93a9ed0a866099a230ed5146a5bb7d16fd5c9b14 --head 89fcbb3c6c4636a5c9f61bb7c264af94107b4364 -s x86_64-linux
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 1 package
- `gh-stack`
