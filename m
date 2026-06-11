From: "detroyejr" <detroyejr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plex-desktop: disabling bundled gmmlib
Date: Thu, 11 Jun 2026 22:33:40 +0000
Message-ID: <528535.c4685669428@nixpkgs.nixlore.dev>
In-Reply-To: <528535@nixpkgs.nixlore.dev>
References: <528535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528535#issuecomment-4685669428
X-GitHub-Login: detroyejr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

Thanks for submitting a PR. I'm testing this out on some of my hardware and noticing that there's a noticeable drop in frame rate when playing 4k video.

Intel GPU Top shows the following on:
CPU: Intel(R) Core(TM) i5-9500T (6) @ 3.70 GHz
GPU: Intel UHD Graphics 630 @ 1.10 GHz [Integrated]

Nixpkgs Version:

https://github.com/user-attachments/assets/5d8b5aeb-14b2-4cad-9d9c-732b844bf545

Patched Version:

https://github.com/user-attachments/assets/ef076178-2477-4fe6-87b9-20205d2e3ed6

I've not used this tool but I'd assume higher numbers here are good? I've tried on a number of other intel devices and get similar results and none of them have issues with hardware decoding that I can tell.

I'd assume you're seeing the reverse on your end since playback is smoother? Can you let me know what CPU/GPU you have?
