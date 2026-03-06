From: "eprovst" <eprovst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multiviewer-for-f1: 2.5.1 -> 2.7.1
Date: Fri, 06 Mar 2026 23:16:54 +0000
Message-ID: <497318.c4014720306@nixpkgs.nixlore.dev>
In-Reply-To: <497318@nixpkgs.nixlore.dev>
References: <497318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497318#issuecomment-4014720306
X-GitHub-Login: eprovst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did a bit more digging. It seems like the correct flow would be that the r-ryantm bot detects that the package is outdated and create a pull request. As those are fully automated you as maintainer are allowed to merge them.

Only, the update script is currently broken: https://nixpkgs-update-logs.nix-community.org/multiviewer-for-f1/2026-03-05.log
