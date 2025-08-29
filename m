From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plex: Unable to download plexmediaserver_1.41....._amd64.deb file during build
Date: Fri, 29 Aug 2025 04:02:19 +0000
Message-ID: <437846.c3235640564@nixpkgs.nixlore.dev>
In-Reply-To: <437846@nixpkgs.nixlore.dev>
References: <437846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437846#issuecomment-3235640564
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update your nixos-25.05 or nixos-unstable input/channel.
The version you're trying to build was yanked by upstream due to a security issue.
An update was merged for unstable in https://github.com/NixOS/nixpkgs/pull/433769 and backported for nixos-25.05 in https://github.com/NixOS/nixpkgs/pull/434009
