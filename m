From: "RavingGrob" <RavingGrob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: firmware updater can not update steam controller (2026)
Date: Thu, 14 May 2026 00:21:33 +0000
Message-ID: <518150.c4446240820@nixpkgs.nixlore.dev>
In-Reply-To: <518150@nixpkgs.nixlore.dev>
References: <518150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518150#issuecomment-4446240820
X-GitHub-Login: RavingGrob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For those who may be confused as to why programs.steam settings just don't seem to work; you can't have declared steam in environment.systemPackages as well... that overrides programs.steam settings.
