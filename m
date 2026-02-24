From: "AuricViolet" <AuricViolet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ALVR: Errors with 'Failed to create VAAPI encoder'
Date: Tue, 24 Feb 2026 16:04:46 +0000
Message-ID: <469740.c3953153122@nixpkgs.nixlore.dev>
In-Reply-To: <469740@nixpkgs.nixlore.dev>
References: <469740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469740#issuecomment-3953153122
X-GitHub-Login: AuricViolet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oddly enough, I've had the same issue with OBS...I was able to remedy it by using an override with a bunch of random VAAPI libraries included, from what I remember the sandboxed nature of the app stops it from seeing system level VAAPI installs.

I've tried a bunch of env variables on loading to point it in the right direction, but no success yet,
