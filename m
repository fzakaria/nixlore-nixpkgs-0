From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Allow disabling compatibility symlinks for ImageMagick7
Date: Sat, 22 Nov 2025 17:53:17 +0000
Message-ID: <464055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464055
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ImageMagick 7 makes all separate utilities outdated and makes them a simple symlink to main utility. They are still there for compatibility but for end user who wants only imagemagick itself it is namespace cluttering. I would like to see two packages one minimal and one with symlinks so user would be able to choose

@dotlambda
@rhendric
@faukah

---
GitHub: https://github.com/NixOS/nixpkgs/issues/464055
