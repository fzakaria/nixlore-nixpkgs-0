From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: make the version correlated to the release we are in
Date: Wed, 22 Oct 2025 21:48:47 +0000
Message-ID: <454680.c3434309242@nixpkgs.nixlore.dev>
In-Reply-To: <454680@nixpkgs.nixlore.dev>
References: <454680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454680#issuecomment-3434309242
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The version of `nixos-rebuild` isn't supposed to have any significant meaning. The old version didn't even set a version, and the only reason I did set a version in `nixos-rebuild-ng` is because it is required if you're using `pname`.
