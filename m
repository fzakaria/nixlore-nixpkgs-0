From: "JulesdeCube" <JulesdeCube@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [26.05] ffmpeg_9: init at 9.0
Date: Fri, 21 Aug 2026 07:39:05 +0000
Message-ID: <551962.c5366765995@nixpkgs.nixlore.dev>
In-Reply-To: <551962@nixpkgs.nixlore.dev>
References: <551962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551962#issuecomment-5366765995
X-GitHub-Login: JulesdeCube
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

ffmpeg 9.0 require at lease `amf-headers` version 1.5.2 (https://github.com/FFmpeg/FFmpeg/blob/release/9.0/configure#L7904)

seems like `amf-headers` has been updated on unstable but hasn't been backport. (see https://github.com/NixOS/nixpkgs/pull/517395)

@devusb can `amf-headers` upgrade from 1.5.0 to 1.5.2 be backport to nixos-26.05 ?
