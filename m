From: "roblabla" <roblabla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra: 12.1.2 -> 12.1.4
Date: Fri, 02 Oct 2026 09:10:49 +0000
Message-ID: <563623.c5948852468@nixpkgs.nixlore.dev>
In-Reply-To: <563623@nixpkgs.nixlore.dev>
References: <563623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563623#issuecomment-5948852468
X-GitHub-Login: roblabla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could we move the reproducibility fixes to a separate MR? I think it'd be better to first update to 12.1.4 (especially since there's an open CVE (https://github.com/NixOS/nixpkgs/issues/567656), and review the reproducibility fixes separately so they can be looked at on their own merit.
