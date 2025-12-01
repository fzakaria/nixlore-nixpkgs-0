From: "pks-t" <pks-t@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kodiPackages.sendtokodi: Add deno to PATH for YouTube JS challenges
Date: Mon, 01 Dec 2025 20:40:51 +0000
Message-ID: <466006.c3598739625@nixpkgs.nixlore.dev>
In-Reply-To: <466006@nixpkgs.nixlore.dev>
References: <466006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466006#issuecomment-3598739625
X-GitHub-Login: pks-t
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mynacol Thanks for creating the issue! I'm a bit surprised that Deno would actually be needed -- I always had the understanding that sendtokodi knows to forward YouTube requests to the youtube addon. But I might very well be mistaken here.

In any case, I think solving this in yt-dlp is the most sensible way forward for now, as it addresses the issue where it comes from in a central location. It also ensures that we cannot mistakenly pick up a version of ffmpeg different than the one yt-dlp was orignially built with, which is a good thing.
