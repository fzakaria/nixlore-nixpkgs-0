From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/userborn: import legacy /var/lib/nixos state on first run
Date: Sat, 01 Aug 2026 22:37:57 +0000
Message-ID: <510342.r4835939124@nixpkgs.nixlore.dev>
In-Reply-To: <510342@nixpkgs.nixlore.dev>
References: <510342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510342#pullrequestreview-4835939124
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good to me now. Nice work! Just needs to be rebased.

Can we already make a commitment of when we remove the importLegacyState option? My conservative suggestion is: we keep it for one extra release after the release in which we make Userborn the default. e.g. if we make it the default in 26.11 we will still include it in 27.05 and drop it right after before 27.11.

I would even be in favour of dropping it more quickly and giving users one release to migrate.

Reviewed-by: nikstur <nikstur@users.noreply.github.com>
