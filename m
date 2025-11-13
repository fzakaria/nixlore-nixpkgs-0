From: "collinarnett" <collinarnett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: signal-desktop: crash on startup when using gpu
Date: Thu, 13 Nov 2025 14:53:00 +0000
Message-ID: <459481.c3528194001@nixpkgs.nixlore.dev>
In-Reply-To: <459481@nixpkgs.nixlore.dev>
References: <459481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459481#issuecomment-3528194001
X-GitHub-Login: collinarnett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to 7.78.0 still have the same problem. 

> Try starting it minimised with --start-in-tray option and then once again in different terminal session to see if the window shows up.

I tried this using `signal-desktop --use-tray-icon --ozone-platform-hint=auto` in one terminal session and then ` signal-desktop --use-tray-icon` in another session and still nothing. I also tried just plain ` signal-desktop` in the other window and that didn't work as well.
