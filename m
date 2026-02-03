From: "IncredibleLaser" <IncredibleLaser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: kdenlive
Date: Tue, 03 Feb 2026 08:24:08 +0000
Message-ID: <483540.c3839811537@nixpkgs.nixlore.dev>
In-Reply-To: <483540@nixpkgs.nixlore.dev>
References: <483540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483540#issuecomment-3839811537
X-GitHub-Login: IncredibleLaser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another option is to override kdenlive's ffmpeg-full input since this is fixed with ffmpeg 7: `kdenlive.override { ffmpeg-full = pkgs.ffmpeg_7-full; };`
