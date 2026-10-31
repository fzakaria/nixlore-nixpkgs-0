From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] aws-lc: allow building with prefixed symbols
Date: Sat, 31 Oct 2026 22:11:06 +0000
Message-ID: <581545.r5725188941@nixpkgs.nixlore.dev>
In-Reply-To: <581545@nixpkgs.nixlore.dev>
References: <581545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581545#pullrequestreview-5725188941
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] built unprefix
- [x] tested unprefixed
- [x] built an npins with unprefixed
- [x] ldd shows awslc 
- [x] npins works
- [x] built a prefixed aws-lc
- [x] prefixed tests pass
- [x] built trusttunnel-endpoint
- [x] ldd shows awslc
- [x] built exe prints version - doesn't explore

Reviewed-by: RossSmyth <RossSmyth@users.noreply.github.com>
