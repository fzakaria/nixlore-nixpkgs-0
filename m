From: "nick-linux8" <nick-linux8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlc4: init at 3.0.24-unstable-2026-10-07
Date: Tue, 08 Sep 2026 03:58:08 +0000
Message-ID: <558714.c5578943536@nixpkgs.nixlore.dev>
In-Reply-To: <558714@nixpkgs.nixlore.dev>
References: <558714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558714#issuecomment-5578943536
X-GitHub-Login: nick-linux8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry it has taken me awhile to see this, I have been busy. I built the package and tested playback, codec support, and formats(FLAC, MP4, MP3, & Webm) so far I do not see any issues here. I also check some .so files and it seems all the build flags and important pieces are bundled. Detected my intel hardware for rendering fine as well. Haven't checked code for a review yet. But thank you for your effort on this as VLC 4 has been a LONG time in waiting this will be a good addition for us. What are your thoughts on update cadence for this being a master branch build, and just to be blunt I have to ask are we willing to keep up with a moving release like this? I'm more than willing to help out where I can
