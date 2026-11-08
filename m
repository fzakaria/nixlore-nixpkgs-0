From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdf5_2: gate szip support with an hdf5 like argument flag
Date: Sun, 08 Nov 2026 12:33:33 +0000
Message-ID: <584688.r5817887698@nixpkgs.nixlore.dev>
In-Reply-To: <584688@nixpkgs.nixlore.dev>
References: <584688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584688#pullrequestreview-5817887698
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`szipSupport` needs to be propagated via `passthru`. Numerous packages currently using hdf5-1.14 use this flag to decide if they should build with szip support.
