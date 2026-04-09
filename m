From: "jpds" <jpds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus: 3.10.0 -> 3.11.1
Date: Thu, 09 Apr 2026 07:15:10 +0000
Message-ID: <508177.c4212262492@nixpkgs.nixlore.dev>
In-Reply-To: <508177@nixpkgs.nixlore.dev>
References: <508177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508177#issuecomment-4212262492
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like you need to add the fix from: https://github.com/prometheus/prometheus/issues/18471

I had built this a couple of days ago and had wondered why the bot hadn't bumped this - that's why I added the update script at #454900.

Regarding adding yourself as a maintainer - I'd like to see a more sustained history of contributions before someone joins as a maintainer (also beyond just version bumps).
