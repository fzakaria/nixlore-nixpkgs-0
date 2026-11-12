From: "kleinbem" <kleinbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-migrate: fix startup panic, set version
Date: Thu, 12 Nov 2026 00:42:39 +0000
Message-ID: <584660.c6810920223@nixpkgs.nixlore.dev>
In-Reply-To: <584660@nixpkgs.nixlore.dev>
References: <584660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584660#issuecomment-6810920223
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @NixOS/golang: `go-migrate` currently panics on startup due to gosnowflake's negative serial CA cert with Go 1.23. This is a minimal 1-commit fix for the unmaintained package. CI is green and ready for review.
