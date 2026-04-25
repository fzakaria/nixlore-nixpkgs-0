From: "WitteShadovv" <WitteShadovv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] brave-origin: init at 1.91.157
Date: Sat, 25 Apr 2026 04:16:56 +0000
Message-ID: <511131.c4318024889@nixpkgs.nixlore.dev>
In-Reply-To: <511131@nixpkgs.nixlore.dev>
References: <511131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511131#issuecomment-4318024889
X-GitHub-Login: WitteShadovv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the broader work in #513143 :)

Could maintainers clarify the preferred path here? My understanding is that this PR is narrower in scope and may be easier to review and merge first, while #513143 takes a broader approach that could be layered on afterward. @buckley310 mentioned it might be smart to wait until Origin has stabilized before merging everything together, which also seems reasonable.

> For example, it does not seem to include the Tor feature.

Just a small heads up: I would not necessarily treat that as a drawback for Origin. Brave’s own docs say that its “Private Window with Tor” is not equivalent to Tor Browser, and recommend Tor Browser where anonymity or safety is the goal. So objectively there is not much use of Tor in Brave if even the developer recommends another product.

> Brave Nightly also lets you choose more specifically what to keep

My understanding is that this is related to Brave Origin’s more configurable upgrade-mode behavior, and that it will reach stable channels soon.
