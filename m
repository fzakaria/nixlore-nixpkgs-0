From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pipeline: fix playback errors; overhaul build
Date: Sat, 03 Jan 2026 11:47:50 +0000
Message-ID: <470280.c3707000020@nixpkgs.nixlore.dev>
In-Reply-To: <470280@nixpkgs.nixlore.dev>
References: <470280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470280#issuecomment-3707000020
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> YouTube video player is still not able to work as it reports a yt-dlp error with the requested format not being found

Updating `clapper` and `clapper-enhancers` to 0.10.0 seems to fix this issue:

https://github.com/user-attachments/assets/c5f61d71-03b0-466e-86a5-373e4fab822b

I'll open a PR shortly
