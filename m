From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: include xenfv patch
Date: Sun, 16 Aug 2026 16:19:54 +0000
Message-ID: <553275.c5308412287@nixpkgs.nixlore.dev>
In-Reply-To: <553275@nixpkgs.nixlore.dev>
References: <553275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553275#issuecomment-5308412287
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will be merged into QEMU eventually. It's been approved by a Xen core developer and they have a bit of leeway with what gets into QEMU. It'll just might take a bit of time because Xen ships an older copy of QEMU to prevent breakages like this from occuring to anyone using the default build environment. Since we use the latest QEMU instead of building Xen's older copy, this patch is necessary until it is merged upstream.
