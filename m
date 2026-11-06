From: "tioan" <tioan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] gotenberg: use upstreams forked unoconv
Date: Fri, 06 Nov 2026 14:31:44 +0000
Message-ID: <578404.c6687257674@nixpkgs.nixlore.dev>
In-Reply-To: <578404@nixpkgs.nixlore.dev>
References: <578404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578404#issuecomment-6687257674
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the backport decision: 8.39.0 and 8.40.0 carry security fixes (ExifTool metadata keys, QPDF password arguments, private IP checks), and #578403 now targets 8.40.0, the final 8.x release. I haven't checked which of these affect 8.34.0.
