From: "philipmw" <philipmw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.xarray: enable local networking on darwin to fix tests
Date: Sat, 15 Aug 2026 23:31:09 +0000
Message-ID: <553089.c5304741077@nixpkgs.nixlore.dev>
In-Reply-To: <553089@nixpkgs.nixlore.dev>
References: <553089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553089#issuecomment-5304741077
X-GitHub-Login: philipmw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some research, I think your approach is more conventional than mine. It doesn't disable the sandbox, and it lets all tests run. I'll close my PR in favor of yours.
