From: "RoGreat" <RoGreat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unityhub: 3.19.5 -> 3.22.5, finalAttrs
Date: Sat, 31 Oct 2026 07:37:38 +0000
Message-ID: <575480.rc4430972723@nixpkgs.nixlore.dev>
In-Reply-To: <575480.rc4430612265@nixpkgs.nixlore.dev>
References: <575480@nixpkgs.nixlore.dev> <575480.rc4430612265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575480#discussion_r4430972723
X-GitHub-Login: RoGreat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unityhub/package.nix b/pkgs/by-name/un/unityhub/package.nix

That's what I wanted to do. Although, everything worked but the licensing. Made me think it's a config/cache issue but that wasn't the case. To avoid breakage I just decided to keep it in `opt` still.
