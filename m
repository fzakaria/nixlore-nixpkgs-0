From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-25.11] flatpak: 1.16.2 -> 1.16.6
Date: Sat, 11 Apr 2026 22:55:18 +0000
Message-ID: <507860.c4230326134@nixpkgs.nixlore.dev>
In-Reply-To: <507860@nixpkgs.nixlore.dev>
References: <507860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507860#issuecomment-4230326134
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that Flatpak 1.16.4 causes issues with running e.g. Steam.
Since this has not been merged yet the backport action for #508601 has failed; ideally we could squash both of those into a single merge to avoid breaking applications intermittently.
