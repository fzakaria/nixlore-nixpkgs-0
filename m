From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yt-dlp: 2025.10.22 -> 2025.11.12, add JS runtime
Date: Tue, 18 Nov 2025 23:08:13 +0000
Message-ID: <460892.c3549804856@nixpkgs.nixlore.dev>
In-Reply-To: <460892@nixpkgs.nixlore.dev>
References: <460892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460892#issuecomment-3549804856
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why did you not move the ytdl-ejs to by-name?

I am reading this like I forgot a review comment in the thread, but I could not find any previous comment regarding this.

We also have CI for this, so no new packages under `pkgs` are added that are not under by-name.
I also just double-checked that python packages do not have by-name packages, yet (?). So unless we promote yt-dlp-ejs to a toplevel package (it is a python packages, so it doesn't belong there) then it cannot be under by-name.
