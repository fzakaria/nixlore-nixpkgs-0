From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] tilt: 0.37.3 -> 0.37.5
Date: Sun, 19 Jul 2026 18:50:29 +0000
Message-ID: <543581.r4731289865@nixpkgs.nixlore.dev>
In-Reply-To: <543581@nixpkgs.nixlore.dev>
References: <543581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543581#pullrequestreview-4731289865
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Verified this backport against the current `release-26.05` tip:

- the stable patch ID exactly matches source commit `50a76acaf9e42c4a6e3c1f6abb9cd05f77128598`;
- the change applies cleanly to current Stable;
- `tilt` 0.37.5 builds successfully on x86_64-linux;
- `tilt version`, `tilt --help`, and Bash completion generation pass.

Assisted-by: pi coding agent / Mika (OpenAI gpt-5.6-sol)

Reviewed-by: geri1701 <geri1701@users.noreply.github.com>
