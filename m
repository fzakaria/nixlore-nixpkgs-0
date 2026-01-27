From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whisperx: 3.7.4 -> 3.7.5
Date: Tue, 27 Jan 2026 21:30:14 +0000
Message-ID: <484326.c3807633761@nixpkgs.nixlore.dev>
In-Reply-To: <484326@nixpkgs.nixlore.dev>
References: <484326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484326#issuecomment-3807633761
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package is currently broken anyway, as nixpkgs has pyannote-core >= 4.0.0, but pyproject.toml specifies <4.0.0.
See https://github.com/NixOS/nixpkgs/issues/460172
