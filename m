From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ly: 1.3.0 -> 1.3.1
Date: Thu, 22 Jan 2026 20:38:32 +0000
Message-ID: <475590.c3786589246@nixpkgs.nixlore.dev>
In-Reply-To: <475590@nixpkgs.nixlore.dev>
References: <475590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475590#issuecomment-3786589246
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks chief, that's very kind of you.

No worries!

> I know you said you don't use a display manager, and while it is true that you don't necessarily need one, it's always useful to be able to quickly lock the screen and it's very convenient to be launched in the graphical interface, where you spend most of your time. ly is very minimal an text based, maybe this is your sign to give it a try, I'm sure you will like it.

Thanks for the suggestion.  My current setup is to start my Wayland session from `.bash_profile` so all I do is to log in from TTY.  I use [`wlock`](https://codeberg.org/sewn/wlock) as my screen locker, which implements `ext-session-lock-v1`.  I use `wlock` alongside with `swayidle`.  Is there any other benefit I can get from using `ly`?
