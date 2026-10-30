From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Gcc checksum fixes
Date: Fri, 30 Oct 2026 02:34:26 +0000
Message-ID: <553534.c6513543925@nixpkgs.nixlore.dev>
In-Reply-To: <553534@nixpkgs.nixlore.dev>
References: <553534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553534#issuecomment-6513543925
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I'm not sure the checksum test would even make sense for cross compilation, purely from a platform/dependency-theoretical perspective. Also note how `enableChecksum` is currently only true when `buildPlatform` == `hostPlatform` == `targetPlatform`.
