From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Heroic: The way Heroic is packaged it's leads to GTA V not launching
Date: Sat, 09 Aug 2025 05:27:56 +0000
Message-ID: <431569.c3170363962@nixpkgs.nixlore.dev>
In-Reply-To: <431569@nixpkgs.nixlore.dev>
References: <431569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431569#issuecomment-3170363962
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It needs Epic Game Launcher from ..../bin/x64/win32, but win32 doesn't exist as it was removed during the installation.

That's not quite correct.  There is no `win32` folder when the `bin` folder is removed from the build output, because we never run the step that fetches the helper binaries.  We will need these added to nixpkgs.
