From: "MidAutumnMoon" <MidAutumnMoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mozc: 2.30.5544.102 -> 3.35.6354
Date: Sat, 17 Oct 2026 05:47:57 +0000
Message-ID: <531687.c6230347956@nixpkgs.nixlore.dev>
In-Reply-To: <531687@nixpkgs.nixlore.dev>
References: <531687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531687#issuecomment-6230347956
X-GitHub-Login: MidAutumnMoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, a quick heads up. Recent staging-next cycle brings qtbase to 6.12 and it breaks mozc. But upstream already fixed that:

- https://github.com/google/mozc/commit/29c082a64b577b661694148760a2ae19817beb57
- https://github.com/google/mozc/commit/0136c35782536cb43d710575c311cd4185982738 (release 3.34.6345 → 3.35.6354)
