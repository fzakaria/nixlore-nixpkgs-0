From: "gromif" <gromif@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: euphonica: album covers fail to load and are repeatedly cached
Date: Sun, 30 Aug 2026 16:57:46 +0000
Message-ID: <557510.c5470034656@nixpkgs.nixlore.dev>
In-Reply-To: <557510@nixpkgs.nixlore.dev>
References: <557510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/557510#issuecomment-5470034656
X-GitHub-Login: gromif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I applied the patch locally and can confirm that it fixes the issue for me. After building Euphonica with the patched derivation, album covers load correctly.
