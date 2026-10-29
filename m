From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mopidy: 3.4.2 -> 4.0.5
Date: Thu, 29 Oct 2026 07:31:22 +0000
Message-ID: <543550.c6490747564@nixpkgs.nixlore.dev>
In-Reply-To: <543550@nixpkgs.nixlore.dev>
References: <543550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543550#issuecomment-6490747564
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Breaking changes are now restricted absent an exception

Thanks for pointing this out. This update also fixes a confirmed security issue affecting Mopidy 3.4.2: clients that can reach the unauthenticated API can bypass the `file/media_dirs` restrictions ([upstreamreport](https://redirect.github.com/mopidy/mopidy/issues/2350)). [RFC85](https://github.com/NixOS/rfcs/blob/master/rfcs/0085-nixos-release-stabilization.md#definitions) allows breaking changes for security fixes, but prefers patches over updates. Given the broader move to Mopidy 4 and the Tidal/YTMusic incompatibilities, would you recommend asking the release managers to accept this update under that exception, or first applying a targeted security fix to 3.4.2 and delaying the migration?
