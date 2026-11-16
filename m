From: "silicalet" <silicalet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: programs.dux-files: user service PATH hides session applications, so opening files fails
Date: Mon, 16 Nov 2026 05:53:04 +0000
Message-ID: <588906.c6908576194@nixpkgs.nixlore.dev>
In-Reply-To: <588906@nixpkgs.nixlore.dev>
References: <588906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/588906#issuecomment-6908576194
X-GitHub-Login: silicalet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing. I mischaracterized this.

The drop-in PATH is `systemd.defaultPath`, which is intentionally minimal for user services. A file manager running as that service not seeing session binaries is that policy, not a module defect. Leaving `programs.dux-files.systemd.enable` off runs it in the session environment, where the handler resolves.

Sorry for the noise.
