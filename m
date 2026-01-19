From: "czadikem" <czadikem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/jellyseerr: fails to start if configDir is changed
Date: Mon, 19 Jan 2026 17:11:48 +0000
Message-ID: <457739.c3769416765@nixpkgs.nixlore.dev>
In-Reply-To: <457739@nixpkgs.nixlore.dev>
References: <457739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/457739#issuecomment-3769416765
X-GitHub-Login: czadikem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it is due to the system service not having a GID or UID set https://github.com/seerr-team/seerr/issues/1788
