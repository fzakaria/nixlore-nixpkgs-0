From: "gitman-101111" <gitman-101111@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] livekit-libwebrtc: use ffmpeg_9
Date: Fri, 13 Nov 2026 12:19:56 +0000
Message-ID: <586977.c6852697370@nixpkgs.nixlore.dev>
In-Reply-To: <586977@nixpkgs.nixlore.dev>
References: <586977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586977#issuecomment-6852697370
X-GitHub-Login: gitman-101111
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's possible they've been mitigated in a different way in nixpkgs and it's a non-issue. In fact, that's what I originally assumed before trying to submit a PR 😄 
I'm just going off of my sbomnix/grype scan against my nix store.

The specific CVEs are below, in no particular order:
CVE-2026-70632
CVE-2026-70628
CVE-2026-52296
CVE-2026-96611
CVE-2026-52297
CVE-2026-70631
CVE-2026-70629
CVE-2026-70630
CVE-2026-52295
