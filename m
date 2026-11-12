From: "laundmo" <laundmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/esphome: Fails to build device image due to missing `sh` binary
Date: Thu, 12 Nov 2026 18:25:40 +0000
Message-ID: <586902.c6832278962@nixpkgs.nixlore.dev>
In-Reply-To: <586902@nixpkgs.nixlore.dev>
References: <586902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/586902#issuecomment-6832278962
X-GitHub-Login: laundmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Its not just Platformio anymore, esphome has like a custom downloader for specific toolchains and cmake+ninja build path as well, thats i think what caused this issue and why it wasn't reported: my guess is it only happens with non-Platformio builds.
