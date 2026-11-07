From: "EpicEric" <EpicEric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] splayer-next: 1.1.0 -> 1.2.0, use bundled ffmpeg, add missing system lib
Date: Sat, 07 Nov 2026 11:25:43 +0000
Message-ID: <578621.r5811909985@nixpkgs.nixlore.dev>
In-Reply-To: <578621@nixpkgs.nixlore.dev>
References: <578621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578621#pullrequestreview-5811909985
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This shouldn't be bundling FFmpeg. It should use the system one instead, like it does for aws-lc.
