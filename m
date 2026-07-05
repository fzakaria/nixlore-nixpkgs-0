From: "urbas" <urbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mypyllant: 0.9.15 -> 0.9.16
Date: Sun, 05 Jul 2026 07:58:49 +0000
Message-ID: <538592.c4885312410@nixpkgs.nixlore.dev>
In-Reply-To: <538592@nixpkgs.nixlore.dev>
References: <538592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538592#issuecomment-4885312410
X-GitHub-Login: urbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build is failing due to the downstream mypyllant-component's strict dependency version constraint on the mypyllant package. I bumped both in my home assistant setup and it worked well. I'll create a PR to bump both at the same time (hopefully by tomorrow).
