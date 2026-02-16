From: "vdemeester" <vdemeester@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goconvey: fix build with Go 1.25+
Date: Mon, 16 Feb 2026 13:39:43 +0000
Message-ID: <490992.c3908558061@nixpkgs.nixlore.dev>
In-Reply-To: <490992@nixpkgs.nixlore.dev>
References: <490992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490992#issuecomment-3908558061
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to use a minimal patch file.

I understand the proper approach is to update `go.mod`/`go.sum` via `go get -u golang.org/x/tools@latest` and submit that upstream. I can create a PR to goconvey for the dependency update and then use `fetchpatch` here to reference it.
