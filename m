From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.reinkpy: init at 2.240918.1-unstable-2026-10-20
Date: Fri, 09 May 2025 20:03:11 +0000
Message-ID: <405652.c2867765349@nixpkgs.nixlore.dev>
In-Reply-To: <405652@nixpkgs.nixlore.dev>
References: <405652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405652#issuecomment-2867765349
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you very much for noticing!

I only tested this package with `pysnmp` and `zeroconf` added to the `dependencies` list but since I couldn't get that to work and the packages are marked as optional, I commented them out. I guess they are not so optional after all.

Now I added them back and added a `longDescription` so it is more likely that users are aware of the issue.
