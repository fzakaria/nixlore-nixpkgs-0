From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/servarr: Harden systemd services for sonarr and radarr
Date: Mon, 26 Jan 2026 16:49:06 +0000
Message-ID: <483483.c3800598436@nixpkgs.nixlore.dev>
In-Reply-To: <483483@nixpkgs.nixlore.dev>
References: <483483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483483#issuecomment-3800598436
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> People would have to add their mounted directories with series/movies into ReadWritePaths, would that require a changelog entry? Or alternatively we could just remove that part of the hardening if its too strict?

At this point its likely too strict. It would be nice to use mountpoints like the prowlarr module. So maybe lets loosen the restrictions here for now.

Can you also split the commit into two one for each service. titled roughly like `nixos/sonarr: harden systemd service`.
