From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] celluloid: disable youtubeSupport by default
Date: Wed, 19 Nov 2025 09:11:39 +0000
Message-ID: <463121.c3551614026@nixpkgs.nixlore.dev>
In-Reply-To: <463121@nixpkgs.nixlore.dev>
References: <463121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463121#issuecomment-3551614026
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(To add context to this PR, it's because celluloid -> mpv -> yt-dlp -> deno -> librusty_v8.a)

Turning off youtube support at this very remote location doesn't seem very efficient to me. We don't even have `binaryNativeCode` tagged to deno. Maybe we can discuss switching the default js parser for yt-dlp or something.

yt-dlp PR that introduced deno: https://github.com/NixOS/nixpkgs/pull/460892
