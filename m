From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keybase{,-gui}: 6.5.1 -> 6.6.3
Date: Wed, 13 May 2026 17:58:08 +0000
Message-ID: <497751.r4284165700@nixpkgs.nixlore.dev>
In-Reply-To: <497751@nixpkgs.nixlore.dev>
References: <497751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497751#pullrequestreview-4284165700
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not to sure about having `kbfs` and the `keybase-gui` in the `by-name/ke/keybase` directory. This is probably against the spirit of RFC 140 and would be better if both got their respected entry in `by-name`. This could also be rebased on top of #514031 which already implements this suggestion.

Otherwise the update looks good to me.
