From: "ynty" <ynty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: direnv
Date: Fri, 24 Apr 2026 12:40:12 +0000
Message-ID: <513019.c4313212735@nixpkgs.nixlore.dev>
In-Reply-To: <513019@nixpkgs.nixlore.dev>
References: <513019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513019#issuecomment-4313212735
X-GitHub-Login: ynty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't build direnv on aarch64-darwin either, but the issue I encounter is: during the `checkPhase`, the build process gets stuck at arbitrary points and the terminal stops printing new information (even with --print-build-logs --verbose).
