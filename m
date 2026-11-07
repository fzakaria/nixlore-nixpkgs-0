From: "mirdukkkkk" <mirdukkkkk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] [26.05] python3Packages.pypdf: 6.15.0 -> 6.21.4
Date: Sat, 07 Nov 2026 20:43:18 +0000
Message-ID: <582473.c6712775930@nixpkgs.nixlore.dev>
In-Reply-To: <582473@nixpkgs.nixlore.dev>
References: <582473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582473#issuecomment-6712775930
X-GitHub-Login: mirdukkkkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failures came from tzdata 2026e's time-dependent now.ck test on the old base, fixed in staging-26.05 by e2837c75aa05. Rebased; pypdf builds and tests pass on 3.13 and 3.14. Could you re-run nixpkgs-review?

ocrmypdf currently fails on staging-26.05 due to pillow-heif tests, unrelated
