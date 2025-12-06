From: "Seldaek" <Seldaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] build-support/php: improve PHP builder stability
Date: Sat, 06 Dec 2025 12:52:48 +0000
Message-ID: <459254.c3620219087@nixpkgs.nixlore.dev>
In-Reply-To: <459254@nixpkgs.nixlore.dev>
References: <459254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459254#issuecomment-3620219087
X-GitHub-Login: Seldaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I find option 2 more workable for the time being. Eventually at some point we hope to provide immutable archives but as long as that is not true, option 1sucks because it doesn't unpack the zips no, it just downloads them, and indeed the zips are not stable.
