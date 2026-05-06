From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencloud: 7.3.0 -> 7.4.0
Date: Wed, 06 May 2026 14:45:46 +0000
Message-ID: <511471.c4389226629@nixpkgs.nixlore.dev>
In-Reply-To: <511471@nixpkgs.nixlore.dev>
References: <511471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511471#issuecomment-4389226629
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also note that opencloud likely should indeed point at 4.0.5, not 6.0.0, as 4.0.5 is the current production release and 6.0.0 the rolling release. Defaulting to the rolling release has led to the current situation where NixOS 25.11 users have unknowingly been stuck on a longtime EOL version of opencloud.
Rolling releases are only supported for three weeks:

https://docs.opencloud.eu/docs/admin/resources/lifecycle/
