From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jspecify: build fromSource with gradle
Date: Sun, 17 May 2026 05:06:34 +0000
Message-ID: <521149.r4304841404@nixpkgs.nixlore.dev>
In-Reply-To: <521149@nixpkgs.nixlore.dev>
References: <521149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521149#pullrequestreview-4304841404
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This mostly looks great, just a minor **non-blocking** (read: don't let this stop you from merging) nitpick.

Also, consider including an update script like this:

https://github.com/NixOS/nixpkgs/blob/81dfceac22510aa0d6b196c9bf4ccea8ad3daf14/pkgs/by-name/an/animeko/package.nix#L265-L268

which makes the comment at lines 28-29 unnecessary.
