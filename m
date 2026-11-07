From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] air-formatter: fix build with system libs
Date: Sat, 07 Nov 2026 09:47:35 +0000
Message-ID: <584295.r5811393591@nixpkgs.nixlore.dev>
In-Reply-To: <584295@nixpkgs.nixlore.dev>
References: <584295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584295#pullrequestreview-5811393591
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Builds on x86_64-linux, LGTM.

Unrelated change, but could we also add the fix below to the postInstall? It would break if the build platform can't execute the binary.
