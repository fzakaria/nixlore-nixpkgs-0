From: "eetwas" <eetwas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jami: fix build
Date: Thu, 20 Nov 2025 08:05:48 +0000
Message-ID: <462889.r3486203018@nixpkgs.nixlore.dev>
In-Reply-To: <462889@nixpkgs.nixlore.dev>
References: <462889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462889#pullrequestreview-3486203018
X-GitHub-Login: eetwas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'd suggest only bumping dhtnet to the version it was bumped to in source and not further (see [daemon bump](https://git.jami.net/savoirfairelinux/jami-client-qt/-/commit/15d0a8512756ed3e49aea41efe3cd44ba4e32c4e) and [dhtnet bump therein](https://git.jami.net/savoirfairelinux/jami-daemon/-/commit/ea74bd3a8f954fa5ebb754b29df53657ef669b2a))

other than that lgtm, builds
