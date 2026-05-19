From: "wwmoraes" <wwmoraes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.r8127: init at 11.015.00
Date: Tue, 19 May 2026 11:37:44 +0000
Message-ID: <520140.c4487342104@nixpkgs.nixlore.dev>
In-Reply-To: <520140@nixpkgs.nixlore.dev>
References: <520140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520140#issuecomment-4487342104
X-GitHub-Login: wwmoraes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fair enough. Closing this then. Thanks again @drupol for the reviews. It was [put to good use](https://github.com/wwmoraes/nurpkgs/commit/8d051cfb4fcbc19c4e86034b487295ee75a0bb7c) already ;)

If anyone comes for this and can't just use a newer kernel: I've published the driver in my [NUR repository](https://github.com/wwmoraes/nurpkgs), available as an overlay there at `nur.repos.wwmoraes.overlays.r8127`. It's also acessible via regular flake overlays (`inputs.<name>.overlays.r8127`) if you prefer to skip the NUR input.
