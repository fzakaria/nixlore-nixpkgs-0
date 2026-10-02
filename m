From: "itzTheMeow" <itzTheMeow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pegasus-frontend: 0-unstable-2026-07-18 -> 0-unstable-2026-10-02
Date: Fri, 02 Oct 2026 00:08:24 +0000
Message-ID: <569225.c5943074982@nixpkgs.nixlore.dev>
In-Reply-To: <569225@nixpkgs.nixlore.dev>
References: <569225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569225#issuecomment-5943074982
X-GitHub-Login: itzTheMeow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

without qtimageformats:
https://github.com/user-attachments/assets/fd0acfa4-a69b-466f-97f7-72e28e207216

with it, the webp images load properly

im going to submit an upstream pr for the gcc incompatibility and then i'll update the comment with it
upstream takes a bit to review PRs so the CXX17 flag can be dropped on the next version bump
