From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: add warning on no updated channels
Date: Thu, 09 Apr 2026 12:19:03 +0000
Message-ID: <508121.r4082210891@nixpkgs.nixlore.dev>
In-Reply-To: <508121@nixpkgs.nixlore.dev>
References: <508121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508121#pullrequestreview-4082210891
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I am thinking more that we should alert the user that using `--upgrade` or `--upgrade-all` with Flakes is probably not what the user expect since this will not upgrade their system, just the channels (that are not used in a Flakes system unless for adhoc usage with `import <nixpkgs>`, but even then generally it is recommended that the user set the channels as their Flake inputs instead).
