From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nheko: apply patch to fix rendering of replies with QT 6.9.2
Date: Tue, 23 Sep 2025 07:38:56 +0000
Message-ID: <445413.r3256667748@nixpkgs.nixlore.dev>
In-Reply-To: <445413@nixpkgs.nixlore.dev>
References: <445413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445413#pullrequestreview-3256667748
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I tried building and running nheko from this checkout but it seems completely broken on NixOS 25.05, I guess it may be some caching issue. Backporting the commit to release-25.05 instead seems fine.

Reviewed-by: rnhmjoj <rnhmjoj@users.noreply.github.com>
