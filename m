From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphene-hardened-malloc: 2025092700 -> 2026071500
Date: Fri, 17 Apr 2026 11:00:29 +0000
Message-ID: <461111.c4267442221@nixpkgs.nixlore.dev>
In-Reply-To: <461111@nixpkgs.nixlore.dev>
References: <461111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461111#issuecomment-4267442221
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yeah, I think we should just switch back to github releases. I guess it would be enough to remove updateScript and rryan-tm should fallback to releases instead of tags? I guess `nix-update-script` will still use tags
