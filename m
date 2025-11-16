From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pianobar
Date: Sun, 16 Nov 2025 13:27:54 +0000
Message-ID: <462099.c3538755840@nixpkgs.nixlore.dev>
In-Reply-To: <462099@nixpkgs.nixlore.dev>
References: <462099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462099#issuecomment-3538755840
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like one of the many ffmpeg 8 incompatibilities we've been seeing lately. So this probably needs a patch or a pin. Fix should be similar to any of the [latest PRs](https://github.com/NixOS/nixpkgs/pulls?q=ffmpeg) regarding this. Care to open a PR for this issue, @S0AndS0?
