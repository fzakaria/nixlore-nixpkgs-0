From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tally: init at 1.0
Date: Wed, 16 Sep 2026 17:41:00 +0000
Message-ID: <560260.c5701889411@nixpkgs.nixlore.dev>
In-Reply-To: <560260@nixpkgs.nixlore.dev>
References: <560260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560260#issuecomment-5701889411
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> quite integrated, spammy, with hidden dependencies like dbus and the weird gobject

What's your concern in this case specifically?

> This looks like a very specific software, and not very popular. 

Hm...it's currently part of the [gnome circle program](https://apps.gnome.org/Tally/) and therefor somewhat "official".

> Maybe wait for it to become more popular and see if you can maintain it out-of tree for a while ?

Personally I want to get it packaged within the gnome 51 release since that's where it [has been announced](https://release.gnome.org/51/#gnome-circle). Bobby and Bazaar are already packaged, only tally is missing.
