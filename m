From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsoup_3: 3.6.6 -> 3.7.1
Date: Mon, 13 Jul 2026 22:07:39 +0000
Message-ID: <541570.c4963220568@nixpkgs.nixlore.dev>
In-Reply-To: <541570@nixpkgs.nixlore.dev>
References: <541570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541570#issuecomment-4963220568
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note that https://gitlab.gnome.org/GNOME/libsoup/-/tags/3.7.1 is a development release.

Yes, but i am not sure it is responsible to wait for a full release considering there is various issues including remote code execution. This is an http library. It should fall within the security critical packages category. Upstream used to release an update ~once every month. The last stable update is from February. This *feels* irresponsible to me.


> * [CVE-2026-0719](https://github.com/advisories/GHSA-8x3f-4jvw-ww73): https://gitlab.gnome.org/GNOME/libsoup/-/commit/1972635264f1d9ab1823c8b6becf921b4125b513

this fix was incomplete, see https://gitlab.gnome.org/GNOME/libsoup/-/commit/303256edac53bd9321fb6ec61924ea82f04ed284 (only in 3.7.1 afaict)



> * [CVE-2026-1536](https://github.com/advisories/GHSA-x4cc-vgcc-h5h4)
> * [CVE-2026-2369](https://github.com/advisories/GHSA-rm63-3cv3-qm5w)

yep, oops, will remove from commit message
