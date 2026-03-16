From: "sebastianpetrovski" <sebastianpetrovski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] litellm: 1.80.0 -> 1.81.14
Date: Mon, 16 Mar 2026 05:15:48 +0000
Message-ID: <497015.c4065106707@nixpkgs.nixlore.dev>
In-Reply-To: <497015@nixpkgs.nixlore.dev>
References: <497015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497015#issuecomment-4065106707
X-GitHub-Login: sebastianpetrovski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada I ran `nixpkgs-review pr 497015 --no-shell --print-result` on `x86_64-linux`.

Results:
- ✅ 88 packages built
- ❌ 12 packages failed, all `aider-chat` variants (`aider-chat`, `aider-chat-full`, `aider-chat-with-{bedrock,browser,help,playwright}` and corresponding `.dist` outputs)

All failures show the same root cause in aider tests:
`ValueError: PermissionDeniedError is in litellm but not in aider
