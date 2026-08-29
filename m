From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] music-assistant: 2.9.13 -> 2.10.3
Date: Sat, 29 Aug 2026 17:34:39 +0000
Message-ID: <547702.rc3887224613@nixpkgs.nixlore.dev>
In-Reply-To: <547702.patch.57ecf0521ee1@nixpkgs.nixlore.dev>
References: <547702@nixpkgs.nixlore.dev> <547702.patch.57ecf0521ee1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547702#discussion_r3887224613
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiosendspin/default.nix b/pkgs/development/python-modules/aiosendspin/default.nix

518fe617e8f044c3c9d44325ad2b3e942a1b4c6b should
say `python3Packages.aiosendspin: 6.0.5 -> 9.1.1`
not `python3Packages.aiosendspin: 6.0.5 -> 7.0.0`
