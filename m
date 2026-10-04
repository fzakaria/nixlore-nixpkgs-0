From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcc.libbpf-tools: init at 0.37.0
Date: Sun, 04 Oct 2026 10:40:37 +0000
Message-ID: <488231.r5405515313@nixpkgs.nixlore.dev>
In-Reply-To: <488231@nixpkgs.nixlore.dev>
References: <488231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488231#pullrequestreview-5405515313
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Sorry for the delay I've just played with this and it looks good enough for me.


If this gets merged I'll send upstream bcc a patch for the makefile to allow using system blazesym so the patch doesn't need to get rebased all the time; they've been open enough about this iirc (or was it bpftrace... well it can't hurt to try anyway)

I won't bother until this is merged though

(Also each tool is small enough but if the point is to have small tools with little deps easily installable it might make sense to split with a metapackage just making links for easy testing, but that can be done once someone complains about that, I don't think we want this now)

Reviewed-by: martinetd <martinetd@users.noreply.github.com>
