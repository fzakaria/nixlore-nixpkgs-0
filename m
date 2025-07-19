From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio: 31.1.0 -> 31.1.1
Date: Sat, 19 Jul 2025 02:07:21 +0000
Message-ID: <426305.c3091386363@nixpkgs.nixlore.dev>
In-Reply-To: <426305@nixpkgs.nixlore.dev>
References: <426305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426305#issuecomment-3091386363
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did a basic sanity check on x86_64-linux.

Captured a recording of my desktop and microphone in Sway, played the video back in mpv, seems to be capturing and working as expected.

I also fixed the build errors for the plugins that are failing in #426507 and #426516
