From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsoup_3: 3.6.6 -> 3.7.1
Date: Mon, 13 Jul 2026 23:34:24 +0000
Message-ID: <541570.c4963857183@nixpkgs.nixlore.dev>
In-Reply-To: <541570@nixpkgs.nixlore.dev>
References: <541570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541570#issuecomment-4963857183
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, but i am not sure it is responsible to wait for a full release considering there is various issues including remote code execution.

We can either pick up the individual patches, hoping they apply, or review the release more closely, hoping there is no breakage. Either is fine with me but I do not currently have time for that.

> this fix was incomplete, see [gitlab.gnome.org/GNOME/libsoup/-/commit/303256edac53bd9321fb6ec61924ea82f04ed284](https://gitlab.gnome.org/GNOME/libsoup/-/commit/303256edac53bd9321fb6ec61924ea82f04ed284) (only in 3.7.1 afaict)

Yes the follow-up is in the next bullet point (CVE-2026-12478).
