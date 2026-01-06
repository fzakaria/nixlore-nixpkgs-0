From: "Maxwell-lt" <Maxwell-lt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] outfox: 0.5.0-pre042 -> 0.5.0-pre043
Date: Tue, 06 Jan 2026 21:01:46 +0000
Message-ID: <477218.c3716336928@nixpkgs.nixlore.dev>
In-Reply-To: <477218@nixpkgs.nixlore.dev>
References: <477218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477218#issuecomment-3716336928
X-GitHub-Login: Maxwell-lt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backporting is definitely worth it.

Right after I added the previous release to Nixpkgs, I realized that there was a relatively critical bug where the game tries to write settings to the install folder: https://github.com/NixOS/nixpkgs/pull/277255#issuecomment-1974877683, so we should definitely backport so that it will be usable on stable without the workaround.
