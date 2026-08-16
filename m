From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotify: update ffmpeg from 4 to 7
Date: Sun, 16 Aug 2026 13:10:36 +0000
Message-ID: <552655.c5307598838@nixpkgs.nixlore.dev>
In-Reply-To: <552655@nixpkgs.nixlore.dev>
References: <552655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552655#issuecomment-5307598838
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Spotify tried to load Versions 58 to 61 for compatability reasons.

Not sure I follow, does that mean it's fine if it's not available anymore?

> Notice that this can also be verified without having to login by using strings:

This only shows the libraries to be loaded (I believe to also get stuff dlopened at runtime?), but not whether it actually works though.
