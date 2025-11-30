From: "RohanHart" <RohanHart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-workspaces: replace `ffmpeg` with `ffmpeg-full`
Date: Sun, 30 Nov 2025 23:32:54 +0000
Message-ID: <463165.c3593855452@nixpkgs.nixlore.dev>
In-Reply-To: <463165@nixpkgs.nixlore.dev>
References: <463165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463165#issuecomment-3593855452
X-GitHub-Login: RohanHart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drupol `dcvclient` is looking for `libavcodec.so.61` but you've pulled in `libavcodec.so.62`. https://github.com/NixOS/nixpkgs/pull/462704 suggests you'll want `ffmpeg_7`
