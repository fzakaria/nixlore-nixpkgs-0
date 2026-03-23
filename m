From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] direnv: no external linkmode
Date: Mon, 23 Mar 2026 19:21:38 +0000
Message-ID: <502769.r3994098172@nixpkgs.nixlore.dev>
In-Reply-To: <502769@nixpkgs.nixlore.dev>
References: <502769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502769#pullrequestreview-3994098172
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

As the patched string is already in an `ifeq ($(shell uname), Darwin)` branch, there is no sense in gating the `substituteInPlace` behind an `stdenv.hostPlatform.isDarwin`, so this should be fine :)

Reviewed-by: bengsparks <bengsparks@users.noreply.github.com>
