From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bazarr: add settings option
Date: Wed, 13 May 2026 00:11:08 +0000
Message-ID: <507378.c4435843968@nixpkgs.nixlore.dev>
In-Reply-To: <507378@nixpkgs.nixlore.dev>
References: <507378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507378#issuecomment-4435843968
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the kind handoff! I'll open a superseding PR shortly with the env-var approach.

The SQL question you raised is a good one, although it's probably out of scope for this PR. I don't have any good ideas besides what you're doing with raw SQL (which bypasses schema validation) or hitting bazarr's REST API (which requires an API key and idempotency handling).
