From: "SUPERCILEX" <SUPERCILEX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ringboard: 0.12.2-unstable-2025-09-23 -> 0.13.2-unstable-2025-12-19
Date: Sat, 20 Dec 2025 00:39:58 +0000
Message-ID: <472514.c3677092394@nixpkgs.nixlore.dev>
In-Reply-To: <472514@nixpkgs.nixlore.dev>
References: <472514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472514#issuecomment-3677092394
X-GitHub-Login: SUPERCILEX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is that normal?

Yes, this is the GUI running in daemon mode. To truly kill it you can use Shift+Esc and you'll see that the command terminates. You can also fiddle around in two terminals to understand the behavior better. Run `ringboard-egui` in one terminal and then again in the other terminal. The second instance will kill the first. Now if you change the second command to `ringboard-egui toggle` it'll finish instantly and will actually open the instance from the first terminal.
