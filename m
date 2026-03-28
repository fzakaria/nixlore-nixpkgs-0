From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ALVR: Errors with 'Failed to create VAAPI encoder'
Date: Sat, 28 Mar 2026 18:20:03 +0000
Message-ID: <469740.c4148561329@nixpkgs.nixlore.dev>
In-Reply-To: <469740@nixpkgs.nixlore.dev>
References: <469740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469740#issuecomment-4148561329
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So even on latest nixos-unstable, but with the ALVR package downgraded (20.13.0) those errors will popup. But I can just close them, and then open the game manually on Steam, and it works (only tried Beat Saber) thus far.

https://github.com/user-attachments/assets/f6cc200c-11fa-4514-a482-94c1a636dbc1

Reading up on the issue in the other thread, it seems like other distros are getting the same errors, however, they continue to work (like me when downgraded).

So this might very well not be the root cause of why it isn't working. It would be nice with a bisect of ALVR, to know which commit actually broke it.
