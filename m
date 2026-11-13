From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] piper-tts: move to python3Packages
Date: Fri, 13 Nov 2026 17:19:44 +0000
Message-ID: <568982.rc4566425051@nixpkgs.nixlore.dev>
In-Reply-To: <568982.patch.914a6cf8db7d@nixpkgs.nixlore.dev>
References: <568982@nixpkgs.nixlore.dev> <568982.patch.914a6cf8db7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568982#discussion_r4566425051
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/piper-tts/package.nix b/pkgs/by-name/pi/piper-tts/package.nix

I don't like that the commit that moves things also does other changes. They are really hard to review. I would like them to be like:
- one commit moves everything and does as little as possible else
- all the other fixes and changes that are good and great, get there own commit, so that someone can easily review them
