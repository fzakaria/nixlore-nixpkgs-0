From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg_8: fix vulkan vp9
Date: Mon, 13 Apr 2026 15:43:05 +0000
Message-ID: <508756.c4237709718@nixpkgs.nixlore.dev>
In-Reply-To: <508756@nixpkgs.nixlore.dev>
References: <508756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508756#issuecomment-4237709718
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There already is a PR for updating to ffmpeg 8.1, which includes this fix: #501631

I’m not sure whether the stable channel will accept an ffmpeg update (especially given the 26.05 schedule in #503391). But if ffmpeg 8.1 (as a breaking change) doesn’t make it into the 26.05 window in time, this small patch might still be useful as a targeted fix.
