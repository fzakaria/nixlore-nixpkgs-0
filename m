From: "Apollo-sudo767" <Apollo-sudo767@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Niri won't launch from login manager
Date: Sat, 02 Aug 2025 03:08:19 +0000
Message-ID: <430230.c3146165096@nixpkgs.nixlore.dev>
In-Reply-To: <430230@nixpkgs.nixlore.dev>
References: <430230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430230#issuecomment-3146165096
X-GitHub-Login: Apollo-sudo767
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aug 01 16:34:13 nyx systemd[1]: Started greetd.service.
Aug 01 16:34:13 nyx greetd[1693]: pam_unix(greetd:session): session opened for user greeter(uid=988) by (uid=0)
Aug 01 16:34:13 nyx greetd[1693]: gkr-pam: gnome-keyring-daemon started properly
Aug 01 16:34:32 nyx greetd[1953]: gkr-pam: unable to locate daemon control file
Aug 01 16:34:32 nyx greetd[1953]: gkr-pam: stashed password to try later in open session
Aug 01 16:34:33 nyx greetd[1953]: pam_unix(greetd:session): session opened for user apollo(uid=1000) by (uid=0)
Aug 01 16:34:33 nyx greetd[1953]: gkr-pam: gnome-keyring-daemon started properly and unlocked keyring
Aug 01 16:34:51 nyx greetd[2294]: pam_unix(greetd:session): session opened for user greeter(uid=988) by (uid=0)
Aug 01 16:34:51 nyx greetd[2294]: gkr-pam: gnome-keyring-daemon started properly
Aug 01 16:35:09 nyx greetd[2426]: gkr-pam: unable to locate daemon control file
Aug 01 16:35:09 nyx greetd[2426]: gkr-pam: stashed password to try later in open session
Aug 01 16:35:10 nyx greetd[2426]: pam_unix(greetd:session): session opened for user apollo(uid=1000) by (uid=0)
Aug 01 16:35:10 nyx greetd[2426]: gkr-pam: gnome-keyring-daemon started properly and unlocked keyring
Aug 01 16:35:22 nyx greetd[2739]: pam_unix(greetd:session): session opened for user greeter(uid=988) by (uid=0)
Aug 01 16:35:22 nyx greetd[2739]: gkr-pam: gnome-keyring-daemon started properly
Aug 01 16:35:32 nyx greetd[1692]: error: check_children: greeter exited without creating a session
Aug 01 16:35:32 nyx systemd[1]: Stopping greetd.service...
Aug 01 16:35:32 nyx systemd[1]: greetd.service: Deactivated successfully.
Aug 01 16:35:32 nyx systemd[1]: Stopped greetd.service.
Aug 01 16:35:32 nyx systemd[1]: greetd.service: Consumed 264ms CPU time, 25.6M memory peak, 4.4M read from disk.
