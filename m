From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Heroic: fix helper programs
Date: Fri, 15 Aug 2025 19:48:46 +0000
Message-ID: <432183.c3192560709@nixpkgs.nixlore.dev>
In-Reply-To: <432183@nixpkgs.nixlore.dev>
References: <432183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432183#issuecomment-3192560709
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I see.

In any case, I'll open a PR that handles the pinning of `comet-gog` in a more "ergonomic" way. (aka. how I'd like it to be).
You can take inspiration, if you want to.

I'll also include the dummy service thing as a passthru, so you'll be able to do `comet-gog.dummy-service` for it.
