From: "TesseractCat" <TesseractCat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] slippi-launcher: init at 2.13.3
Date: Fri, 20 Feb 2026 16:45:03 +0000
Message-ID: <488107.c3935959389@nixpkgs.nixlore.dev>
In-Reply-To: <488107@nixpkgs.nixlore.dev>
References: <488107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488107#issuecomment-3935959389
X-GitHub-Login: TesseractCat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on my NixOS system: Launcher launches successfully, however clicking 'play' to launch dolphin gives the error `Required libraries for launching Dolphin may be missing`. I believe that the Slippi AppImage assumes that you have certain libraries present that it doesn't bundle, so we'll need to bundle those as well.
