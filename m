From: "donn" <donn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netgen-vlsi: init at 1.5.314
Date: Fri, 09 Jan 2026 10:06:11 +0000
Message-ID: <477797.r3643207118@nixpkgs.nixlore.dev>
In-Reply-To: <477797@nixpkgs.nixlore.dev>
References: <477797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477797#pullrequestreview-3643207118
X-GitHub-Login: donn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Broadly fine, though a bit bloated? You may use https://github.com/fossi-foundation/nix-eda/blob/main/nix/netgen.nix as a reference which is a simpler derivation we've been using since ~~2013~~ 2023, albeit, we don't support X11 so you have a strict upgrade in terms of that.
