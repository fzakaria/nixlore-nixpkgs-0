From: "contrafiat" <contrafiat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onlyoffice-desktopeditors: 9.4.0 -> 10.0.0
Date: Wed, 28 Oct 2026 04:15:57 +0000
Message-ID: <575151.c6460513535@nixpkgs.nixlore.dev>
In-Reply-To: <575151@nixpkgs.nixlore.dev>
References: <575151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575151#issuecomment-6460513535
X-GitHub-Login: contrafiat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW:

Tested on NixOS under sway / wayland

- Launches fine; new 10.0 start page renders
- Opened and edited docx / xlsx: looks ok
- no new warnings from 9.4.0 (mostly noise)

Also compared the 9.4.0 and 10.0.0 .debs: file layout is unchanged, the only new
external lib is libxcb-shape (already provided by libxcb), and the AGPL LICENSE
text is identical, so no packaging changes are needed. (Claude-assisted check)

Note for users: upstream says 10.0 is a fully rebuilt app and some settings
don't carry over (cloud sign-ins must be redone). See the CHANGELOG.

@nh2 @GTrunSec this looks ok to merge.
