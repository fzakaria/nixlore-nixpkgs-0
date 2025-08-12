From: "dingdang66686" <dingdang66686@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bilibili: enable hardware video decode & improve wayland experience.
Date: Tue, 12 Aug 2025 04:28:50 +0000
Message-ID: <432832.c3177655310@nixpkgs.nixlore.dev>
In-Reply-To: <432832@nixpkgs.nixlore.dev>
References: <432832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432832#issuecomment-3177655310
X-GitHub-Login: dingdang66686
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use this commandLineArg to test out: `--enable-features=AcceleratedVideoDecodeLinuxGL`, according to [ArchWiki](https://wiki.archlinux.org/title/Chromium#Hardware_video_acceleration), use wayland to get better performance: `--ozone-platform=wayland`.
https://github.com/user-attachments/assets/e67d3641-8442-46f4-8a68-f089f3b4cd57
