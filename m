From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/bot: request read permissions for members
Date: Sat, 01 Nov 2025 15:34:02 +0000
Message-ID: <457566.c3476465824@nixpkgs.nixlore.dev>
In-Reply-To: <457566@nixpkgs.nixlore.dev>
References: <457566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457566#issuecomment-3476465824
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NixOS/org I'll need an org owner to help me out with the permissions of the nixpkgs-ci app here. The app now needs **read** permissions for the following:
- Repository > Administration: read-only
- Organization > Members: read-only

This is to support the new GHA-based merge-bot, which needs to read team memberships of committers and maintainers teams. This was introduced in #451168 and currently labeling fails in all PRs.
