From: "kleinbem" <kleinbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-credential-nostr: init at 0.1.0-unstable-2026-10-03
Date: Sat, 03 Oct 2026 01:07:01 +0000
Message-ID: <569173.c5963937849@nixpkgs.nixlore.dev>
In-Reply-To: <569173@nixpkgs.nixlore.dev>
References: <569173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569173#issuecomment-5963937849
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### 🧪 Runtime Verification
Tested on `x86_64-linux` (NixOS):
- Verified via Git credential helper protocol (`stdin` / `stdout`) with `capability[]=authtype`.
- Successfully generates signed NIP-98 (kind:27235) HTTP Authorization bearer tokens for relay git push/fetch operations.
