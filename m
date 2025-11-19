From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] celluloid: disable youtubeSupport by default
Date: Wed, 19 Nov 2025 14:02:19 +0000
Message-ID: <463121.c3552867041@nixpkgs.nixlore.dev>
In-Reply-To: <463121@nixpkgs.nixlore.dev>
References: <463121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463121#issuecomment-3552867041
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If this is a concern for you, set config.allowNonSourcePredicate accordingly, then you would get an eval error with the default yt-dlp

Yes, this is how I noticed this problem. :)) Overrides always work but more overrides mean more rebuilds. This problem is caused by the design of nix so I don't know if there is a perfect solution.
