From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: x2t.components.doctrenderer
Date: Thu, 08 Jan 2026 08:20:52 +0000
Message-ID: <477805.c3722740396@nixpkgs.nixlore.dev>
In-Reply-To: <477805@nixpkgs.nixlore.dev>
References: <477805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477805#issuecomment-3722740396
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like there's an API change where `Holder` changed to `This`(?) which might be easy enough to patch, but even with that change linking libv8 fails. As a workaround using libv8 from node_20 instead of from node_24 seems to work.
