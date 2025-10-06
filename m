From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick: 7.1.2-4 -> 7.1.2-5
Date: Mon, 06 Oct 2025 23:03:21 +0000
Message-ID: <449279.c3374575550@nixpkgs.nixlore.dev>
In-Reply-To: <449279@nixpkgs.nixlore.dev>
References: <449279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449279#issuecomment-3374575550
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, the passthru tests are failing on this version, but not on 7.1.2-3. I didn't check 7.1.2-4 because it wasn't cached and I couldn't fetch it.

I did manually test the `convert` binary for 7.1.2-5, and it seems to be working fine.
