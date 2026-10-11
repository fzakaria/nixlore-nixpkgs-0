From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia: enable acpid with mkDefault
Date: Sun, 11 Oct 2026 14:39:00 +0000
Message-ID: <569549.r5483698474@nixpkgs.nixlore.dev>
In-Reply-To: <569549@nixpkgs.nixlore.dev>
References: <569549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569549#pullrequestreview-5483698474
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'm not sure acpid has _exactly nothing_ to do in your scenario, since the X driver is proprietary, but it does receive the events and potentially can react. (Brightness maybe?..)

Anyway, this is not for this patch to consider. The code change is correct. I will trim the commit message before merging since it's over-verbose and tautological as-is.

Reviewed-by: booxter <booxter@users.noreply.github.com>
