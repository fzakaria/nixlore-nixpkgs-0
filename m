From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: use a file again, just be smarter about it
Date: Fri, 13 Mar 2026 11:58:24 +0000
Message-ID: <499206.c4054588192@nixpkgs.nixlore.dev>
In-Reply-To: <499206@nixpkgs.nixlore.dev>
References: <499206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499206#issuecomment-4054588192
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the documentation it says:

>C, C+
           Recursively copy a file or directory, if the destination files
           or directories do not exist yet or the destination directory
           is empty.

If it doesn't overwrite existing files it makes sense that the tests are breaking.

You have any other tools in mind? A simple `cp`/`install` in `ExecStartPre` is not the way to go I believe. At least that's what I received as feedback (https://github.com/NixOS/nixpkgs/pull/483956#discussion_r2812776172) recently.
