From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: niri: doesn't start after updating to `26.11.20261001`
Date: Sat, 24 Oct 2026 10:41:32 +0000
Message-ID: <575803.c6383227184@nixpkgs.nixlore.dev>
In-Reply-To: <575803@nixpkgs.nixlore.dev>
References: <575803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/575803#issuecomment-6383227184
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not really I think. This is usually caused by mismatched graphic libraries (likely to be `libglvnd` in this case) in this case. There are [similar issues](https://github.com/niri-wm/niri/issues/4689) on upstream repo.
