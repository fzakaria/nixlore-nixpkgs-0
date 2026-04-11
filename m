From: "kpbaks" <kpbaks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uncomment: init at 2.11.0
Date: Sat, 11 Apr 2026 08:22:40 +0000
Message-ID: <446853.rc3067786282@nixpkgs.nixlore.dev>
In-Reply-To: <446853.rc3025305648@nixpkgs.nixlore.dev>
References: <446853@nixpkgs.nixlore.dev> <446853.rc3025305648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446853#discussion_r3067786282
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/uncomment/package.nix b/pkgs/by-name/un/uncomment/package.nix

It is better to use `finalAttrs.version` in case some use `.overrideAttrs { src = # some filepath e.g. ./. }` in which case the tag property is lost
