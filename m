From: "ejiektpobehuk" <ejiektpobehuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] envoy: fix deps fetch by pinning go and providing hashes
Date: Thu, 30 Apr 2026 17:21:38 +0000
Message-ID: <512623.c4354621870@nixpkgs.nixlore.dev>
In-Reply-To: <512623@nixpkgs.nixlore.dev>
References: <512623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512623#issuecomment-4354621870
X-GitHub-Login: ejiektpobehuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@djacu thank you!
This way it's much easier for me to review =]

The only thing left is to figure out the aarch64-linux hash. I might be able to get it tomorrow.

Two nitpicks:
- A short comment near `depsHash` reminding future Go bumpers that `_GO_SDKS` in `0005-…patch` must be regenerated when `GO_VERSION` changes upstream.
- This patch adds `_GO_SDKS` for darwin while the package doesn't support darwin. Leaving as-is is probably fine since it matches upstream's call shape; flagging in case you have a strong preference.

I hope you'll succeed in bringing the patch upstream!
