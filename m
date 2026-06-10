From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] taisei: on darwin now!
Date: Wed, 10 Jun 2026 01:12:38 +0000
Message-ID: <521761.rc3384826652@nixpkgs.nixlore.dev>
In-Reply-To: <521761.rc3384737375@nixpkgs.nixlore.dev>
References: <521761@nixpkgs.nixlore.dev> <521761.rc3384737375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521761#discussion_r3384826652
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/taisei/package.nix b/pkgs/by-name/ta/taisei/package.nix

This should not be discarded, but it should be squashed into the previous commit where these flags were moved, otherwise we will have duplicated flags.
