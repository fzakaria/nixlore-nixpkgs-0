From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.whisperx: 3.7.4 -> 3.7.6
Date: Sun, 01 Feb 2026 07:16:18 +0000
Message-ID: <485629.c3830514099@nixpkgs.nixlore.dev>
In-Reply-To: <485629@nixpkgs.nixlore.dev>
References: <485629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485629#issuecomment-3830514099
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package is currently broken anyway, as nixpkgs has pyannote-core >= 4.0.0, but pyproject.toml specifies <4.0.0.
See #460172
