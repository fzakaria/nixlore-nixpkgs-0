From: "praseodym" <praseodym@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich: 2.7.5 -> 3.0.1
Date: Sun, 05 Jul 2026 17:57:57 +0000
Message-ID: <538371.c4887053353@nixpkgs.nixlore.dev>
In-Reply-To: <538371@nixpkgs.nixlore.dev>
References: <538371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538371#issuecomment-4887053353
X-GitHub-Login: praseodym
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should this be backported to 26.05? My concern is about the mobile app, I believe it requires the same major version of immich, so it would break on 26.05 if it is the case

My iOS app was updated to 3.0.1 build.8 and it still works fine with Immich server 2.7.5 on NixOS 26.05. But indeed since there is no official version skew support policy things might break with a future mobile app version.
