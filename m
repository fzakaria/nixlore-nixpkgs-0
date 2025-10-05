From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freedink: 1.08.20121209 -> 109.6, add maintainer
Date: Sun, 05 Oct 2025 19:36:08 +0000
Message-ID: <448928.c3369277115@nixpkgs.nixlore.dev>
In-Reply-To: <448928@nixpkgs.nixlore.dev>
References: <448928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448928#issuecomment-3369277115
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could anyone with an aarch64-linux machine offer some insight into the potential cause of the build error?
I will test this further on my mac and install asahi linux in it if needed.

This from the older version also needs further investigation:
```
hydraPlatforms = lib.platforms.linux; # sdl-config times out on darwin
```
