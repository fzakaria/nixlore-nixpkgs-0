From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coredns: 1.14.1 -> 1.14.2
Date: Sun, 08 Mar 2026 19:47:24 +0000
Message-ID: <497951.c4019859895@nixpkgs.nixlore.dev>
In-Reply-To: <497951@nixpkgs.nixlore.dev>
References: <497951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497951#issuecomment-4019859895
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should possibly consider a bump to using go 1.26 instead, but will leave that for if someone else wants to do that.

You are probably refering to 

> In addition, the release updates the build to Go 1.26.1, which include security fixes addressing CVE-2026-27137, CVE-2026-27138, CVE-2026-27139, CVE-2026-25679, and CVE-2026-27142.

Those fixes are als on 1.25.8 and those are just written there because security scanner like trivy flag those all day and all binaries that where built with a previous go version.
