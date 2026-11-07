From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srt: 1.5.6 -> 1.5.7
Date: Sat, 07 Nov 2026 18:09:00 +0000
Message-ID: <556761.c6711121424@nixpkgs.nixlore.dev>
In-Reply-To: <556761@nixpkgs.nixlore.dev>
References: <556761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556761#issuecomment-6711121424
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked the upstream diff, it does not introduce breaking API or ABI changes. It adds and enum value to `srt.h`, but that should not be breaking in C in general.
