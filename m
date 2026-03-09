From: "anna328p" <anna328p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polkit: 126 -> 127
Date: Mon, 09 Mar 2026 01:17:21 +0000
Message-ID: <473068.c4020501659@nixpkgs.nixlore.dev>
In-Reply-To: <473068@nixpkgs.nixlore.dev>
References: <473068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473068#issuecomment-4020501659
X-GitHub-Login: anna328p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reposting from #259641:

> https://github.com/NixOS/nixpkgs/pull/473068 (polkit: 126 -> 127) removed the polkit agent SUID helper. cosmic-osd's authentication agent depends on the helper and does not yet have support for the IPC service, which breaks all applications that depend on polkit (https://github.com/pop-os/cosmic-osd/issues/169). The cosmic team apparently targets polkit 124, so the incompatibility is not a priority for them.
> 
> See also https://github.com/pop-os/cosmic-osd/issues/170 for the same issue on Arch Linux. The Arch team's response was to add a patch to their polkit package that brings back the suid binary, though that feels like an unsatisfying solution.
