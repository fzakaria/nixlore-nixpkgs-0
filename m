From: "philipmw" <philipmw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kiro-cli: New terminal UI tries to install packages using bun
Date: Thu, 06 Aug 2026 00:46:01 +0000
Message-ID: <516857.c5199102876@nixpkgs.nixlore.dev>
In-Reply-To: <516857@nixpkgs.nixlore.dev>
References: <516857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516857#issuecomment-5199102876
X-GitHub-Login: philipmw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the issue referenced in the original post that the author opened with Kiro team: https://github.com/kirodotdev/Kiro/issues/9160

For Nixpkgs, I think even if this setting existed, it would be a risk for Nixpkgs to use it. We would be giving users a different version of a runtime component than what the Kiro team included in the release. This could lead to Nix-specific bugs.

The FHS solution is more wasteful in disk space, but maximizes fidelity.
