From: "cdombroski" <cdombroski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: knossosnet: Failure to Launch FSO AppImage on x86_64 NixOS
Date: Mon, 06 Apr 2026 01:47:55 +0000
Message-ID: <507134.c4189955993@nixpkgs.nixlore.dev>
In-Reply-To: <507134@nixpkgs.nixlore.dev>
References: <507134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507134#issuecomment-4189955993
X-GitHub-Login: cdombroski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Knossos.net does not set the executable bit on downloaded FSO builds, but needs it set in order to run the game. Please ensure that the FSO appimage files in the bin directory of Knossos.net's game library are set executable (in your case: `chmod +x /home/is/Games/Knossos/bin/FSO-25.0.0/linux/fs2_open_25_0_0_x64_SSE2*.AppImage`) and try again.
This will need to be done each time you download a new engine, but not for any mods you download.
