From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: microsoft-edge
Date: Thu, 19 Feb 2026 13:03:21 +0000
Message-ID: <492012.c3927164657@nixpkgs.nixlore.dev>
In-Reply-To: <492012@nixpkgs.nixlore.dev>
References: <492012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/492012#issuecomment-3927164657
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like other distributions and the AUR are facing the same issue. The download URL on the Microsoft website is also broken:
See https://github.com/NixOS/nixpkgs/pull/490349#issuecomment-3926897197

[Version 145.0.3800.58: February 14, 2026 (Stable)](https://learn.microsoft.com/en-us/deployedge/microsoft-edge-relnote-stable-channel#version-1450380058-february-14-2026-stable)

For some reason, instead of releasing version .65, the .deb file for .58 was removed from their servers.

[Version 145.0.3800.65: February 17, 2026 (Stable)](https://learn.microsoft.com/en-us/deployedge/microsoft-edge-relnote-stable-channel#version-1450380065-february-17-2026-stable)
