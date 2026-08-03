From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bintools-wrapper: enable structuredAttrs
Date: Mon, 03 Aug 2026 18:57:26 +0000
Message-ID: <548795.r4847621422@nixpkgs.nixlore.dev>
In-Reply-To: <548795@nixpkgs.nixlore.dev>
References: <548795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548795#pullrequestreview-4847621422
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Seems to be correct. A scroll through the file looks fine. I also did `nix eval -f. stdenv.cc.bintools.drvAttrs --json | jq` (of the current master) to see the specific attrs set within the drv. Nothing stands out to me as something that enabling structuredAttrs would break.

Reviewed-by: RossSmyth <RossSmyth@users.noreply.github.com>
