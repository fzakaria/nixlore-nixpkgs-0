From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: spotify: always starts in xwayland (regression from 25.11)
Date: Tue, 16 Jun 2026 19:50:36 +0000
Message-ID: <531950.c4722832100@nixpkgs.nixlore.dev>
In-Reply-To: <531950@nixpkgs.nixlore.dev>
References: <531950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/531950#issuecomment-4722832100
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`--enable-features=UseOzonePlatform --ozone-platform=wayland --enable-wayland-ime=true`
Those flags don't do anything in electron versions greater than 38, and the oldest Electron we support is Electron40 in 26.05. That means there is something that makes Electron think it must run in an x window in your setup. Or something weird in Spotify.
