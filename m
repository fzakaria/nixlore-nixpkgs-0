From: "no-ej" <no-ej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ly: 1.3.0 -> 1.3.1
Date: Fri, 23 Jan 2026 01:41:10 +0000
Message-ID: <475590.c3787729535@nixpkgs.nixlore.dev>
In-Reply-To: <475590@nixpkgs.nixlore.dev>
References: <475590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475590#issuecomment-3787729535
X-GitHub-Login: no-ej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I use `wlock` alongside with `swayidle`. Is there any other benefit I can get from using `ly`?

`ly` is a display manager, `wlock` is a screen locker. Whith `ly` you can change session, it now supports autologin, they are working on multi-user support (AFAIU you are on a single-user PC anyway).

As far as screen locking goes, probably not many benefits. `ly` supports both Wayland and X11 and several init system if these are things you might be interested in. You can switch session with it.

It also has a little bit of retro cool factor if you are into it. You can check `ly` on YouTube and see if you like it.

It has a conspicuous amount of stars for a display manager and yet not many distributions package it, I don't know why it doesn't get more attention, maybe it's too retro for many people.

For the security I'll let you decide as I have never used Wayland myself, I need X11.
