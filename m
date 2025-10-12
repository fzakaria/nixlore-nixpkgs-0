From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nodejs
Date: Sun, 12 Oct 2025 20:24:27 +0000
Message-ID: <451196.c3395321828@nixpkgs.nixlore.dev>
In-Reply-To: <451196@nixpkgs.nixlore.dev>
References: <451196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/451196#issuecomment-3395321828
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I thought that adding `pkgs.nodejs` was the proper way

Having `pkgs.nodejs` on your path would give you an `npm` binary, definitely. I see in the OP you mention using macOS 10.16, you might need to use `pkgs.nodejs_20` – Node.js 22.x official binaries require macOS 11+, Nix ones might have the same requirements.
