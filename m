From: "alyraffauf" <alyraffauf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/orca: Screen reader on by default on non-GNOME desktops, cannot be disabled
Date: Tue, 18 Nov 2025 22:47:29 +0000
Message-ID: <462935.c3549747039@nixpkgs.nixlore.dev>
In-Reply-To: <462935@nixpkgs.nixlore.dev>
References: <462935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462935#issuecomment-3549747039
X-GitHub-Login: alyraffauf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> Why the have to be explicitly declared false is beyond me

Basically the orca user service is now started as part of graphical-session.target, disabling the orca service altogether should prevent it from being created but obviously that's not the solution we need in nixpkgs. We still need orca to work ootb (tho not without request) for people who need screen readers. 

Either way that change doesn't accomplish this and should not have been made as is. Hopefully later I can do some testing on GNOME to see how it works there, but would welcome anyone testing that with the setting I provided in the OP.
