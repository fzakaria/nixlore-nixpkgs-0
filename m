From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yt-dlp: 2025.10.22 -> 2025.11.12
Date: Wed, 12 Nov 2025 10:18:41 +0000
Message-ID: <460852.c3521166583@nixpkgs.nixlore.dev>
In-Reply-To: <460852@nixpkgs.nixlore.dev>
References: <460852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460852#issuecomment-3521166583
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to the upstream project, "[An external JavaScript runtime is now required for full YouTube support](https://github.com/yt-dlp/yt-dlp/releases/tag/2025.11.12)". It _currently_ runs fine without one, but this will probably break once the android sdkless player is blocked by YouTube. The project [writes](https://github.com/yt-dlp/yt-dlp/issues/15012):
> Support for YouTube without a JavaScript runtime is now considered "deprecated." It does still work somewhat; however, format availability will be limited, and severely so in some cases (e.g. for logged-in users). Format availability without a JS runtime is expected to worsen as time goes on, and this will not be considered a "bug" but rather an inevitability for which there is no solution. It's also expected that, eventually, support for YouTube will not be possible at all without a JS runtime.
