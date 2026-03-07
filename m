From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Avoid using `default.target` in typical system-level systemd unit
Date: Sat, 07 Mar 2026 17:15:16 +0000
Message-ID: <495691.c4016955102@nixpkgs.nixlore.dev>
In-Reply-To: <495691@nixpkgs.nixlore.dev>
References: <495691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/495691#issuecomment-4016955102
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the service is only useful in graphical session, choose `graphical.target`.  Otherwise, choose `multi-user.target`.  You can find out that info from the description of the service or the program/project.

If the nixos module has a nixos test, run that test.  Otherwise, try to config and run that service on your machine.  A

1 PR for each module change.  Use git to find people worked on that module and ping them for review.
