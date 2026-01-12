From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Config Request: add options for replaceStdenv, cudaCapabilities, cudaForwardCompat
Date: Mon, 12 Jan 2026 02:46:36 +0000
Message-ID: <479220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479220
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get warnings when I have `config.warnUndeclaredOptions = true;` set on attributes: config.replaceStdenv, config.cudaCapabilities, and config.cudaForwardCompat. Maybe we could add these to `pkgs/top-level/config.nix`? Feel free to close if there's a specific reason they haven't been added that I'm not aware of.

I guess some immediate difficulties arise around what the type of replaceStdenv should be, and similarly what the type of cudaCapabilities should be if it's not set.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/479220
