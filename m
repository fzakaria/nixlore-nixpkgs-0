From: "RavingGrob" <RavingGrob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/steam: fails to launch
Date: Sun, 24 May 2026 09:19:14 +0000
Message-ID: <523427.c4527949863@nixpkgs.nixlore.dev>
In-Reply-To: <523427@nixpkgs.nixlore.dev>
References: <523427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523427#issuecomment-4527949863
X-GitHub-Login: RavingGrob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the setuid is referenced in relation to gamescopeSession, unless you absolutely *need* gamescope, setting  "gamescopeSession.enable=false" is at least a workaround till it's properly addressed in my experience.
