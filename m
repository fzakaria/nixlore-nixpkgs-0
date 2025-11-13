From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vpp: 25.06 -> 25.10, cleanup
Date: Thu, 13 Nov 2025 16:12:38 +0000
Message-ID: <458315.c3528556732@nixpkgs.nixlore.dev>
In-Reply-To: <458315@nixpkgs.nixlore.dev>
References: <458315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458315#issuecomment-3528556732
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 thanks for the review!

All the options are there mostly since all of them except for `withStackTraces` are only needed for specific plugins, and most people will probably not use all of them. They're all still enabled by default so everyone doesn't have to override the package, but I think they're useful in case someone wants a lighter build.
