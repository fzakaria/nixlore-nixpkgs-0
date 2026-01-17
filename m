From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot3: 3.6 -> 3.6.2
Date: Sat, 17 Jan 2026 22:30:10 +0000
Message-ID: <480915.r3674801587@nixpkgs.nixlore.dev>
In-Reply-To: <480915@nixpkgs.nixlore.dev>
References: <480915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480915#pullrequestreview-3674801587
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested on x86_64-linux and diff LGTM.

There are minor modernizations that could be done (`self` -> `finalAttrs`, `rev` -> `tag`, `sha256` -> `hash`) but they are not necessary for a version bump.

Reviewed-by: marcin-serwin <marcin-serwin@users.noreply.github.com>
