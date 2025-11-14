From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atuin-desktop: 0.1.3 -> 0.1.11
Date: Fri, 14 Nov 2025 08:52:47 +0000
Message-ID: <461304.c3531652065@nixpkgs.nixlore.dev>
In-Reply-To: <461304@nixpkgs.nixlore.dev>
References: <461304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461304#issuecomment-3531652065
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following the discussion from https://github.com/NixOS/nixpkgs/pull/448901, the tests still fail on Darwin, but upstream confirmed that testing on Darwin was never intended. The built package should work without a problem. That one skipped test is weird, but ultimately is only something that works when run manually. I will investigate further and potentially ask upstream, but I see no reason to block merging the PR with this.
