From: "TerryGarcia" <TerryGarcia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: simplex-chat-desktop: should require libnotify as a dependency for notifications
Date: Tue, 13 Jan 2026 02:36:15 +0000
Message-ID: <479493.c3741547843@nixpkgs.nixlore.dev>
In-Reply-To: <479493@nixpkgs.nixlore.dev>
References: <479493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479493#issuecomment-3741547843
X-GitHub-Login: TerryGarcia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Even someone with a very minimal desktop will have a notification daemon like dunst. 

I am pretty sure adding dunst to your configuration will result in libnotify being installed, too. 

> You could add the option of installing it without the dependency

Well... I think that is too much trouble for what it is worth because there are currently no options and so adding options just for that seems unnecessary. Especially since a notification daemon like dunst could install libnotify as a dependency. 

What notification daemon are you using? I think it should install libnotify alongside it, no? Did you have one installed that uses libnotify when you noticed the fallback behavior?

Honestly, I still think that adding libnotify as a dependency to this package is probably the wrong place for that dependency to go.
