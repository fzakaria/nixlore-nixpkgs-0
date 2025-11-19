From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] podman-desktop: 1.22.1 -> 1.23.1, update fetcherVersion
Date: Wed, 19 Nov 2025 05:00:10 +0000
Message-ID: <463074.c3550812200@nixpkgs.nixlore.dev>
In-Reply-To: <463074@nixpkgs.nixlore.dev>
References: <463074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463074#issuecomment-3550812200
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for sharing the upstream PR!

I closed this PR because even though we can use nixpkgs-review to test the build with the latest master, we cannot easily test it with a regular `nix run`. I thought it would be better to close it because a rebase will be needed later anyway.

Is it better to re-open and use draft state it now, or keep it closed until the electron PR is merged?
