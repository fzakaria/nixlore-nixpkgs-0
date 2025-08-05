From: "frankitox" <frankitox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.youtube-transcript-api: 1.0.3 -> 1.2.2
Date: Tue, 05 Aug 2025 03:40:26 +0000
Message-ID: <430785.c3153161067@nixpkgs.nixlore.dev>
In-Reply-To: <430785@nixpkgs.nixlore.dev>
References: <430785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430785#issuecomment-3153161067
X-GitHub-Login: frankitox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just found out that the tests pass if I downgrade httpretty version from `1.1.4` to `1.0.5`. I'll stick to my proposed solution of just skipping tests.
