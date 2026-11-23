From: "nathanmartins" <nathanmartins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] golangci-lint: 2.14.0 -> 2.15.0
Date: Mon, 23 Nov 2026 10:52:08 +0000
Message-ID: <574818.c7098626353@nixpkgs.nixlore.dev>
In-Reply-To: <574818@nixpkgs.nixlore.dev>
References: <574818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574818#issuecomment-7098626353
X-GitHub-Login: nathanmartins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could this get the `backport release-26.05` label, like the 2.13.x and 2.14.0 bumps did (#566510 and #557816)?

2.15.0 is backwards compatible: the `exhaustive` option renames keep the old names working as deprecated aliases ([changelog](https://github.com/golangci/golangci-lint/blob/v2.15.0/CHANGELOG.md)). Without it, 26.05 users can't lint projects whose `.golangci.yml` already uses the new values, e.g. `exhaustive.check: [switch, mapliteral]`, which 2.14.0 rejects with `invalid program element "mapliteral"`.
