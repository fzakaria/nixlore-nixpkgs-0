From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/music-assistant: fix yt-dlp challenge solving for YouTube Music
Date: Tue, 18 Nov 2025 13:08:57 +0000
Message-ID: <462641.c3547581852@nixpkgs.nixlore.dev>
In-Reply-To: <462641@nixpkgs.nixlore.dev>
References: <462641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462641#issuecomment-3547581852
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mynacol Possibly, but that would require us to write and carry yet another patch for `music-assitant` just to pass that argument. And I don't really know how well `deno` works without JIT in practice. Good to know JIT-less `deno` was mentioned at least once in your linked `yt-dlp` thread.

I just figured enabling JIT is the simplest and most compatible solution. I am open to revisiting this.
