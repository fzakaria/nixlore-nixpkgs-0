From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] positron-bin: 2026.02.1-5 -> 2026.06.0-211
Date: Mon, 01 Jun 2026 20:16:08 +0000
Message-ID: <518396.rc3336889631@nixpkgs.nixlore.dev>
In-Reply-To: <518396.patch.8e714dad857f@nixpkgs.nixlore.dev>
References: <518396@nixpkgs.nixlore.dev> <518396.patch.8e714dad857f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518396#discussion_r3336889631
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/positron-bin/package.nix b/pkgs/by-name/po/positron-bin/package.nix

This line (98) fails, but replacing it with `cp -r Positron.app/. "$out/Applications/Positron.app"` suceeds.
