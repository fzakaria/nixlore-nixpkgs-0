From: "skiinganchor" <skiinganchor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: clipgrab
Date: Mon, 29 Dec 2025 08:48:07 +0000
Message-ID: <473023.c3695871794@nixpkgs.nixlore.dev>
In-Reply-To: <473023@nixpkgs.nixlore.dev>
References: <473023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473023#issuecomment-3695871794
X-GitHub-Login: skiinganchor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't work because of QT5, [similar issue](https://github.com/NixOS/nixpkgs/issues/33248) happened before with QT4. I believe the best is finding an alternative to clipgrab that doesn't use QT at all.

UPDATE: I just happened to find a better replacements [yt-dlp](https://github.com/yt-dlp/yt-dlp) and [ytdl-sub](https://github.com/jmbannon/ytdl-sub).
