From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] obs-studio-plugins: update 6 plugins to latest
Date: Sat, 28 Mar 2026 20:53:59 +0000
Message-ID: <503182.c4148795680@nixpkgs.nixlore.dev>
In-Reply-To: <503182@nixpkgs.nixlore.dev>
References: <503182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503182#issuecomment-4148795680
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review @SuperSandro2000! Applied all suggestions:
- Switched from `rev` to `tag` in fetchFromGitHub for obs-livesplit-one, obs-move-transition, obs-multi-rtmp, and obs-stroke-glow-shadow
- Removed `v` prefix from obs-stroke-glow-shadow version string and used `tag = "v${version}"` instead
