From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/music-assistant: fix yt-dlp challenge solving for YouTube Music
Date: Tue, 18 Nov 2025 08:03:12 +0000
Message-ID: <462641.c3546047301@nixpkgs.nixlore.dev>
In-Reply-To: <462641@nixpkgs.nixlore.dev>
References: <462641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462641#issuecomment-3546047301
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emilylange not sure where else to put this. You might be able to tighten the MemoryDenyWriteExecute knob again by adding a JIT-disabling toggle towards deno. See https://github.com/yt-dlp/yt-dlp/issues/14404#issuecomment-3475086943.
