From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] losslesscut: init at 3.68.0
Date: Tue, 12 May 2026 03:39:23 +0000
Message-ID: <519226.rc3223538230@nixpkgs.nixlore.dev>
In-Reply-To: <519226.patch.9812036e856e@nixpkgs.nixlore.dev>
References: <519226@nixpkgs.nixlore.dev> <519226.patch.9812036e856e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519226#discussion_r3223538230
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/losslesscut/package.nix b/pkgs/by-name/lo/losslesscut/package.nix

I would advise against referencing `finalAttrs.pname` where we intend to say `"losslesscut"`. `pname` could be overridden to append suffixes, and we only reference `pname` where we want the substituted strings to change together with `finalAttrs.pname`.
