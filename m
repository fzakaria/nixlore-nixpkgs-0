From: "IncredibleLaser" <IncredibleLaser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sqlit-tui: dependency paramiko v4.0.0 onwards breaks SSH tunneling support
Date: Sat, 26 Sep 2026 12:04:06 +0000
Message-ID: <566760.c5846110007@nixpkgs.nixlore.dev>
In-Reply-To: <566760@nixpkgs.nixlore.dev>
References: <566760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/566760#issuecomment-5846110007
X-GitHub-Login: IncredibleLaser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the usual way would be the following:

1. Create a new package in unstable as `paramiko_3` (this would most likely mean to refactor `paramiko` into a generic package like other versioned ones, e.g. `ffmpeg`
2. Change `sqlit-tui`'s `paramiko` input to `paramiko_3`

Also `paramiko` itself is currently unmaintained, so I think there'd need to be a maintainer first.
