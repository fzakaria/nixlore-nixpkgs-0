From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liv.trivial.version: don't make it available as lib.version
Date: Fri, 19 Jul 2019 16:25:56 +0000
Message-ID: <64693.c513291817@nixpkgs.nixlore.dev>
In-Reply-To: <64693@nixpkgs.nixlore.dev>
References: <64693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64693#issuecomment-513291817
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another argument for removing `lib.version` (and `lib.nixpkgsVersion`) is that eventually we may want to move the library into its own repository (i.e. as a separate flake) so it can be used outside of Nixpkgs/NixOS.
