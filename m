From: "PhiliPdB" <PhiliPdB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proton-drive-cli: init at 0.8.0
Date: Thu, 18 Jun 2026 19:08:57 +0000
Message-ID: <530138.c4745289292@nixpkgs.nixlore.dev>
In-Reply-To: <530138@nixpkgs.nixlore.dev>
References: <530138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530138#issuecomment-4745289292
X-GitHub-Login: PhiliPdB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's really strange... Running `nixpkgs-review pr 530138` (or `nix run nixpkgs#nixpkgs-review -- pr 530138` in my case) runs into the hash issue for me. I checkout out the pr locally and ran `nixpkgs-review rev HEAD` and it still failed. But then running `nix-build -A proton-drive-cli` does work (after which I have a correctly build derivation, so `nixpkgs-review` will succeed now). I'm confused...

I won't have time to further debug and investigate this now, so probably gonna ask around in the weekend.
