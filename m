From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: incus: VM agent isn't currently running (>= 6.17) [incus-agent is not longer available]
Date: Thu, 30 Oct 2025 15:35:21 +0000
Message-ID: <457018.c3468638492@nixpkgs.nixlore.dev>
In-Reply-To: <457018@nixpkgs.nixlore.dev>
References: <457018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/457018#issuecomment-3468638492
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you on 25.05 or 25.11? Your system metadata says 25.05, but stable doesn't have incus 6.17. Did you override virtualisation.incus.package on 25.05 to use incus from unstable? If so, that's an unsupported configuration as #445389 also includes module changes.
