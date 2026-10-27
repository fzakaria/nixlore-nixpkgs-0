From: "beardhatcode" <beardhatcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud34Packages.apps.recognize: not automatically detecting ffmpeg-headless binary
Date: Tue, 27 Oct 2026 13:35:22 +0000
Message-ID: <579356.c6443240569@nixpkgs.nixlore.dev>
In-Reply-To: <579356@nixpkgs.nixlore.dev>
References: <579356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/579356#issuecomment-6443240569
X-GitHub-Login: beardhatcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, indeed the latest versions of recognize have updated how ffmpeg is found.

(see https://github.com/nextcloud/recognize/commit/04967a180759150457f6cd0c09a7236c47ceac88)

The following should be extended to also include `getSetting('ffmpeg_binary')`
https://github.com/NixOS/nixpkgs/blob/aea45512208bc6ac844909dd2d468ace448e85d5/pkgs/servers/nextcloud/packages/apps/recognize.nix#L74-L85

I don't know when I will have time for this.
