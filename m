From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/69] spidermonkey_91: drop
Date: Wed, 27 Aug 2025 04:29:13 +0000
Message-ID: <437376.c3226698427@nixpkgs.nixlore.dev>
In-Reply-To: <437376@nixpkgs.nixlore.dev>
References: <437376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437376#issuecomment-3226698427
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, I removed the meta.broken attribute, since that only talks about versions lower than 115

All >= 115 requires SDK 13.3, which is not available at the time I mark darwin as broken. This is no longer the case now but you still need to make sure it builds on darwin when unmarking it as broken. I tried building 128 on this PR [using GitHub actions macos-latest](https://github.com/bobby285271/nixpkgs-test/actions/runs/17257240283/job/48971529794) and it fails.
