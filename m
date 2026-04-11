From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/esphome: replace DynamicUser with static system user
Date: Sat, 11 Apr 2026 15:09:13 +0000
Message-ID: <508178.c4229643572@nixpkgs.nixlore.dev>
In-Reply-To: <508178@nixpkgs.nixlore.dev>
References: <508178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508178#issuecomment-4229643572
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> > Since it's a breaking change, this at least needs a mention in the release notes.
> 
> It isn't really a breaking change. I disabled DynamicUser and systemd does everything for you:

Might be breaking for people using impermanence. Systemd will migrate the data from a persistent directory into a non persisted directory which effectively deletes the files on next reboot.

Now arguably impermanence isnt NixOS core stuff, but it might affect enough users to warrant a release note entry.
