From: "cybardev" <cybardev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyrefly: 0.34.0 -> 0.43.1
Date: Mon, 24 Nov 2025 17:36:40 +0000
Message-ID: <458544.c3571969492@nixpkgs.nixlore.dev>
In-Reply-To: <458544@nixpkgs.nixlore.dev>
References: <458544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458544#issuecomment-3571969492
X-GitHub-Login: cybardev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@daniel-hernandez-sony Hi, thanks for the link. Appreciate it.

Just looked into it and it seems they do a `doCheck = false`, which is why there's no failing tests (cuz there's no tests being run at all).

I didn't want to disable _any_ tests (let alone _all_ of them), but what I can do is for this release just disable the handful of tests that are failing specifically with a `FIXME` or `TODO` comment with the upstream issue linked above, and retry enabling them next update.
