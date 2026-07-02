From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: work around `ld64` hardening issue
Date: Thu, 02 Jul 2026 15:46:42 +0000
Message-ID: <537840.c4867607663@nixpkgs.nixlore.dev>
In-Reply-To: <537840@nixpkgs.nixlore.dev>
References: <537840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537840#issuecomment-4867607663
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ffmpeg-headless compiles with this, but all other ffmpeg rely on the sdl2-compat pkg, which currently also needs ld64 patches. otherwise, looks good
