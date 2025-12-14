From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/jellyfin: Add more lockdown options
Date: Sun, 14 Dec 2025 17:07:26 +0000
Message-ID: <469282.c3651681384@nixpkgs.nixlore.dev>
In-Reply-To: <469282@nixpkgs.nixlore.dev>
References: <469282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469282#issuecomment-3651681384
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! I'm in favor of more hardening, but I've been bit by this before. It would be nice if upstream Jellyfin would have an official `.service` file that they test, but this doesn't seem to be the case.

@jpds you said you tested this on your personal setup, do you have hardware transcoding enabled? This is just to check that this won't break.
