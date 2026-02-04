From: "aurelivia" <aurelivia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/uwsm: Could not find entry
Date: Wed, 04 Feb 2026 21:00:33 +0000
Message-ID: <485123.c3849718122@nixpkgs.nixlore.dev>
In-Reply-To: <485123@nixpkgs.nixlore.dev>
References: <485123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485123#issuecomment-3849718122
X-GitHub-Login: aurelivia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nope! My system is now just completely failing to boot at all with that set to true... I do see the relevant entry in `environment.sessionVariables` again, so perhaps UWSM just needs to set it's own share path independently of displayManager?

EDIT: I did not read the original bug report thorougly enough, as this is exactly what is described there wrt manually enabling displayManager
