From: "omarjatoi" <omarjatoi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] direnv: no external linkmode
Date: Mon, 23 Mar 2026 19:48:34 +0000
Message-ID: <502769.c4113277303@nixpkgs.nixlore.dev>
In-Reply-To: <502769@nixpkgs.nixlore.dev>
References: <502769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502769#issuecomment-4113277303
X-GitHub-Login: omarjatoi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As the patched string is already in an `ifeq ($(shell uname), Darwin)` branch, there is no sense in gating the `substituteInPlace` behind an `stdenv.hostPlatform.isDarwin`, so this should be fine :)

Thanks for confirming @bengsparks! I was wondering about this but didn't get a chance to dig in. Would you mind sharing where you found the `ifeq` branch?

EDIT: ty! was using the wrong search string 😅
