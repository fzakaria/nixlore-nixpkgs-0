From: "muhmud" <muhmud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snyk: 1.1299.1 -> 1.1301.2
Date: Tue, 14 Oct 2025 08:33:53 +0000
Message-ID: <451174.c3400717768@nixpkgs.nixlore.dev>
In-Reply-To: <451174@nixpkgs.nixlore.dev>
References: <451174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451174#issuecomment-3400717768
X-GitHub-Login: muhmud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I took a further look into this; it seems like the nix package is pointing to what is now considered the fallback CLI.

The latest npm package for `snyk` now wraps a static/dynamically linked binary. The nix package should do the same thing, otherwise it's not fully functional.
