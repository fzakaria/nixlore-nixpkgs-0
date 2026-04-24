From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.opentelemetry-{api, instrumentation}: bump
Date: Fri, 24 Apr 2026 01:04:49 +0000
Message-ID: <498050.c4309675788@nixpkgs.nixlore.dev>
In-Reply-To: <498050@nixpkgs.nixlore.dev>
References: <498050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498050#issuecomment-4309675788
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

requests instrumentation hardcodes requests version to python-requests/2.32.3 in all of its tests, but nixpkgs has 2.32.5 packaged

We should either patch it with the correct versions, or just disable tests for this package, as those are just bad tests D:
