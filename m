From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kbdVlock: split out of kbd
Date: Mon, 29 Sep 2025 15:42:26 +0000
Message-ID: <447207.r3280547753@nixpkgs.nixlore.dev>
In-Reply-To: <447207@nixpkgs.nixlore.dev>
References: <447207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447207#pullrequestreview-3280547753
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder whether it might make sense to add `passthru.vlock = kbdVlock` to kbd. This way, any user relying on `kbd.vlock` would (implicitly) receive the new `kbdVlock` and this change would be less breaking.
