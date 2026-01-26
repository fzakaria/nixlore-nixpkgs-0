From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: krita: crash when exporting: Error std::bad_alloc sending event 3 to object file
Date: Mon, 26 Jan 2026 12:56:25 +0000
Message-ID: <483990.c3799477412@nixpkgs.nixlore.dev>
In-Reply-To: <483990@nixpkgs.nixlore.dev>
References: <483990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483990#issuecomment-3799477412
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I originally thought that this bug was Nix-specific due to the drkongqi error, but in fact drkongqi is just KDE's bug report, so I guess there is 2 bugs here: drkongqi is not called (@NixOS/qt-kde may know why?) to report the bug + the crash itself. See https://bugs.kde.org/show_bug.cgi?id=515105 for the upstream bug I filled in Krita.

Note also that I can't save or open any file, it crashes similarly… So I still guess it is nixos-specific, since it seems like it crashes any time a file-opener is opened.
