From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] duckstation: revert removal and update to latest version
Date: Fri, 03 Oct 2025 15:05:11 +0000
Message-ID: <444821.c3366093504@nixpkgs.nixlore.dev>
In-Reply-To: <444821@nixpkgs.nixlore.dev>
References: <444821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444821#issuecomment-3366093504
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've removed both patches, so we aren't including any part of the duckstation source code within nixpkgs. This means that cubeb support will be absent, but users can easily use the SDL backend (I've wrapped pipewire, pulseaudio and jack2).

Edit: forgot alsa, added that in next force push.
