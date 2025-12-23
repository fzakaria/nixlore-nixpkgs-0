From: "mhutter" <mhutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omnissa-horizon-client: 2506 -> 2512
Date: Tue, 23 Dec 2025 10:03:55 +0000
Message-ID: <473511.c3686025136@nixpkgs.nixlore.dev>
In-Reply-To: <473511@nixpkgs.nixlore.dev>
References: <473511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473511#issuecomment-3686025136
X-GitHub-Login: mhutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just remembered that there was an xml issue in the previous PR, creating the need to use `libxml2_13`. Maybe with this update it's possible to use `libxml2` again? Also fine to try this in another PR, if it works.

Good point, I quickly tried just replacing `libxml2` but the application won't start. I'll merge this PR as-is and check libxml later (upstream probably still depends on 2.13)
