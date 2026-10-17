From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] blackbox-terminal: 0.14.0-unstable-2025-08-29 -> 0.15.2
Date: Sat, 17 Oct 2026 21:04:15 +0000
Message-ID: <567193.c6241027588@nixpkgs.nixlore.dev>
In-Reply-To: <567193@nixpkgs.nixlore.dev>
References: <567193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567193#issuecomment-6241027588
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverted the last commit as upstream allowlisted our user agent, so `fetchFromGitLab` should work out of the box again. Yay :)
