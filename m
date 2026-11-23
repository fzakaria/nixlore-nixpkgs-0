From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastmail-desktop: switch to finalAttrs.contents and appimageTools.wrapType2
Date: Mon, 23 Nov 2026 12:08:20 +0000
Message-ID: <591353.c7100546087@nixpkgs.nixlore.dev>
In-Reply-To: <591353@nixpkgs.nixlore.dev>
References: <591353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591353#issuecomment-7100546087
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if we are switching to wrapType2, why have both bin/fastmail and bin/fastmail-desktop? I'd prefer to keep using nixpkgs electron instead of the FHS soon to be EOL...
