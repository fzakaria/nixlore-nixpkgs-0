From: "ebillur" <ebillur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: bintools-wrapper
Date: Fri, 03 Apr 2026 12:43:06 +0000
Message-ID: <506295.c4183326188@nixpkgs.nixlore.dev>
In-Reply-To: <506295@nixpkgs.nixlore.dev>
References: <506295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/506295#issuecomment-4183326188
X-GitHub-Login: ebillur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Suggested fix:** Change stub-ld to use buildPackages.xxd (host xxd) instead of the target xxd or otherwise ensure host tools are taken from buildPackages.
