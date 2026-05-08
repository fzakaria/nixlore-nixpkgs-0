From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki: 25.09.2 -> 25.09.3
Date: Fri, 08 May 2026 04:44:04 +0000
Message-ID: <517686.rc3206322402@nixpkgs.nixlore.dev>
In-Reply-To: <517686.patch.210811905c76@nixpkgs.nixlore.dev>
References: <517686@nixpkgs.nixlore.dev> <517686.patch.210811905c76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517686#discussion_r3206322402
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anki/package.nix b/pkgs/by-name/an/anki/package.nix

Since upstream's `uv.lock` dropped `flask-cors`, we can probably drop this too!
