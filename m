From: "Kalkaro" <Kalkaro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/steam: fails to launch
Date: Mon, 25 May 2026 23:22:42 +0000
Message-ID: <523427.c4537963944@nixpkgs.nixlore.dev>
In-Reply-To: <523427@nixpkgs.nixlore.dev>
References: <523427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523427#issuecomment-4537963944
X-GitHub-Login: Kalkaro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to share some more details about this issue,

With
`programs.gamescope.capSysNice = true;` and 
`programs.steam.gamescopeSession.enable = true;`
I am getting the same error:
`bwrap: setuid use of bubblewrap is not supported in this build`
If I have either (or both!) of them set to false in order to not use setuid (the fix @RavingGrob  mentioned in here)
Steam still doesn't launch, I then get this error: `bwrap: Unexpected capabilities but not setuid, old file caps config?`

This issue doesn't seem to be steam-only; it also happens with the heroic launcher.
