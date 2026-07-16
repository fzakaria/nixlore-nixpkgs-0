From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glasgow: print error message in case of firmware mismatch
Date: Thu, 16 Jul 2026 20:44:50 +0000
Message-ID: <542691.rc3598793104@nixpkgs.nixlore.dev>
In-Reply-To: <542691.rc3598561962@nixpkgs.nixlore.dev>
References: <542691@nixpkgs.nixlore.dev> <542691.rc3598561962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542691#discussion_r3598793104
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glasgow/package.nix b/pkgs/by-name/gl/glasgow/package.nix

Thanks for the heads-up. I ran into some other issues with nonreproducibility when trying the current glasgow main branch. Not sure how long the bump will take, but I stumbled over the missing error message again, so I figured let's fix that first ;-)
