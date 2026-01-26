From: "HarisDotParis" <HarisDotParis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teams-for-linux: upgrade electron 37 to 39
Date: Mon, 26 Jan 2026 13:26:48 +0000
Message-ID: <483994.c3799602549@nixpkgs.nixlore.dev>
In-Reply-To: <483994@nixpkgs.nixlore.dev>
References: <483994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483994#issuecomment-3799602549
X-GitHub-Login: HarisDotParis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested locally successfully, only getting a warning which already existed beforehand, `enable-features switch already set without WebRTCPipeWireCapturer. Screen sharing on Wayland may not work correctly. Please add WebRTCPipeWireCapturer to your enable-features list.`

Opened a separate PR #484005.

I think that this PR and update can be merged nonetheless, as the issue existed already with the previous version and all related functions have been working already. To put it another way, fixing the separate issue mentioned above seems to be just log cosmetics.
