From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fosrl-newt: fix version replacement; fosrl-newt: 1.3.0 -> 1.3.2
Date: Sat, 19 Jul 2025 10:06:40 +0000
Message-ID: <426070.c3092233483@nixpkgs.nixlore.dev>
In-Reply-To: <426070@nixpkgs.nixlore.dev>
References: <426070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426070#issuecomment-3092233483
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Diff seems fine. I guess Go just requires a build-time string replacement to report the correct version?

Yeah, to get the correct version we just replace the placeholder in the `main.go`
`newtVersion := "version_replaceme"`
