From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ovmf: refactor variants into package set
Date: Thu, 21 May 2026 16:28:31 +0000
Message-ID: <522698.r4338680525@nixpkgs.nixlore.dev>
In-Reply-To: <522698@nixpkgs.nixlore.dev>
References: <522698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522698#pullrequestreview-4338680525
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The refactor looks great. I particularly appreciate the reduction in complexity with the `secureBoot`/`msVars` builder steps and the standardisation of `{projectDscPath,firmwarePrefix}ByCpu`.
