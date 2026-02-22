From: "kawaz" <kawaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] authsock-filter: init at 0.1.39
Date: Sun, 22 Feb 2026 17:19:17 +0000
Message-ID: <478393.c3941397047@nixpkgs.nixlore.dev>
In-Reply-To: <478393@nixpkgs.nixlore.dev>
References: <478393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478393#issuecomment-3941397047
X-GitHub-Login: kawaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the review, @ilkecan!

I've applied all the suggested changes:
- Switched from `rec` to `finalAttrs` pattern
- Updated `${version}` references to `${finalAttrs.version}`
- Added `changelog` field to `meta`

Regarding the NUR suggestion — fair point, and I appreciate you bringing it up. I built this tool for my own needs, and I do recognize the audience is niche. I'm relatively new to Nix and thought it'd be a good opportunity to try contributing a package. That said, I have other distribution channels (Homebrew, mise, aqua, cargo), so I'm not particularly attached to getting this into nixpkgs. I'll leave the decision to the maintainers.
