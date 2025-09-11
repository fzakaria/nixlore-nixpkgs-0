From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jiratui: init at 1.1.0
Date: Thu, 11 Sep 2025 18:26:00 +0000
Message-ID: <442025.r3213151342@nixpkgs.nixlore.dev>
In-Reply-To: <442025@nixpkgs.nixlore.dev>
References: <442025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442025#pullrequestreview-3213151342
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please change all uses of `python3.pkgs` to `python3Packages`.

`python3.pkgs` does not always splice packages correctly. `python3Packages` does.
