From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdf5_2: gate szip support with an hdf5 like argument flag
Date: Sun, 08 Nov 2026 16:19:00 +0000
Message-ID: <584688.c6723915666@nixpkgs.nixlore.dev>
In-Reply-To: <584688@nixpkgs.nixlore.dev>
References: <584688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584688#issuecomment-6723915666
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `szipSupport` needs to be propagated via `passthru`. Numerous packages currently using hdf5-1.14 use this flag to decide if they should build with szip support.

Nice catch, thanks. Fixed now.
