From: "mbtns" <mbtns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pcloud: fails to start on NixOS 26.05 with missing EGL libraries
Date: Sat, 06 Jun 2026 10:20:15 +0000
Message-ID: <528746.c4638232651@nixpkgs.nixlore.dev>
In-Reply-To: <528746@nixpkgs.nixlore.dev>
References: <528746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/528746#issuecomment-4638232651
X-GitHub-Login: mbtns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: 
Disabling the systemd autostart service appears to resolve the issue for me. Rebuilding does not yet produce a new store version, so I can't confirm whether the autostart behavior survives an update — I'll report back once I see a new store version after a rebuild. In the meantime, keeping the user service disabled is a reliable workaround.
