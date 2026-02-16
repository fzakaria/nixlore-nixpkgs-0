From: "vdemeester" <vdemeester@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goconvey: fix build with Go 1.25+
Date: Mon, 16 Feb 2026 14:33:31 +0000
Message-ID: <490992.c3908817278@nixpkgs.nixlore.dev>
In-Reply-To: <490992@nixpkgs.nixlore.dev>
References: <490992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490992#issuecomment-3908817278
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to use `fetchpatch` pulling from upstream PR https://github.com/smartystreets/goconvey/pull/703 which updates `go.mod`/`go.sum` to golang.org/x/tools v0.42.0.

Build verified successful.
