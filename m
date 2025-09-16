From: "Hokkaydo" <Hokkaydo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: immich: can't upgrade from 1.131.3 (24.11) to 1.140.2 (25.05)
Date: Tue, 16 Sep 2025 12:38:01 +0000
Message-ID: <443415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/443415
X-GitHub-Login: Hokkaydo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,
It seems, at least on my side, that it is impossible to update an Immich installation to the latest nix-packaged version. Once run, the immich-server complains about a faulty database migration. About that specific problem, the Immich doc requires upgrading first to a version between 1.132.0 and 1.136.0 to update the database's schemes before upgrading further. However, there's no such version available in any Nix channel.

I'm quite an inexperienced nix-user, so I may be missing something, but after a lot of research and digging, I couldn't find a solution online.

If someone could point me in the right direction, many thanks!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/443415
