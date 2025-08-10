From: "Brisingr05" <Brisingr05@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Niri won't launch from login manager
Date: Sun, 10 Aug 2025 05:35:54 +0000
Message-ID: <430230.c3172384564@nixpkgs.nixlore.dev>
In-Reply-To: <430230@nixpkgs.nixlore.dev>
References: <430230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430230#issuecomment-3172384564
X-GitHub-Login: Brisingr05
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think I am facing the same bug, but the manifestation is slightly different. When I try to launch niri in lightdm, rather than a blank screen, I get a quick flash, as if whatever was launched crashed immediately, and am brought back to lightdm. Then, ~15 seconds later, if I have switched to some other TTY, lightdm will suddenly take over the screen again.
> 
> I don't see anything related to niri in `journalctl`.
> 
> Running `niri --session` from a TTY works fine.

1. Can you try another display manager like GDM or SDDM? Multiple niri users have found issues with LightDM, and switching DMs solved the issue.

2. Use `niri-session` instead of `niri --session` in a TTY. The latter is mainly for non-systemd distros, or if you're using an external session manager like UWSM.
