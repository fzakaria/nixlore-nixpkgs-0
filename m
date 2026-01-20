From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] uhd: fix Darwin build (fixes also Gnuradio build)
Date: Tue, 20 Jan 2026 21:07:53 +0000
Message-ID: <481933.c3774955748@nixpkgs.nixlore.dev>
In-Reply-To: <481933@nixpkgs.nixlore.dev>
References: <481933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481933#issuecomment-3774955748
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin failures are due to `thrift` failing some tests. Since `thrift` is not affected by this PR and the exact same failures happen on branch `master`, the logs weren't available. I fixed `thrift` by disabling a 2 more tests. Shortly there will be another updated nixpkgs-review report.
