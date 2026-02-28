From: "jaredmontoya" <jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wyoming-faster-whisper: 2.5.0 -> 3.1.0
Date: Sat, 28 Feb 2026 00:40:48 +0000
Message-ID: <493887.c3975887395@nixpkgs.nixlore.dev>
In-Reply-To: <493887@nixpkgs.nixlore.dev>
References: <493887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493887#issuecomment-3975887395
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested the updated version, zeroconf works now.
Although unfortunately the discovered zeroconf name doesn't actually change in home assistant, it just stays "faster-whisper" no matter the argument to the `--zeroconf` flag. I checked that the flag is passed correctly in the systemd service, so it's probably an upstream bug, or home assistant just doesn't display it.
