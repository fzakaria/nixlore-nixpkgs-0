From: "osbm" <osbm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages: migrate to by-name
Date: Thu, 09 Oct 2025 20:36:28 +0000
Message-ID: <449896.c3387416272@nixpkgs.nixlore.dev>
In-Reply-To: <449896@nixpkgs.nixlore.dev>
References: <449896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449896#issuecomment-3387416272
X-GitHub-Login: osbm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No, nixfmt is not a ratchet check anymore. All files are clean already. Any treefmt failure that shows up is introduced by your PR.

What, this is amazing. I didnt expect All of these nix files to be clean.

At the last step on this script, i am removing the excessive whitelines to help format the python-packages.nix file. Instead i should just run the nixfmt on it.
