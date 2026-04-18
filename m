From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvidia-x11
Date: Sat, 18 Apr 2026 09:20:37 +0000
Message-ID: <510962.c4273320185@nixpkgs.nixlore.dev>
In-Reply-To: <510962@nixpkgs.nixlore.dev>
References: <510962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510962#issuecomment-4273320185
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`590.48.01` - With the current version of "nixos-unstable" the only way you could get this version is if you used the datacenter drivers (which don't have `open` support) or you've calling `mkDriver` with your own configuration.

So I can't reproduce this error since I don't know what you're actually building.
