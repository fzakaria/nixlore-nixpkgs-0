From: "tioan" <tioan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.linode-api: remove
Date: Sun, 22 Nov 2026 10:22:16 +0000
Message-ID: <591465.c7077748300@nixpkgs.nixlore.dev>
In-Reply-To: <591465@nixpkgs.nixlore.dev>
References: <591465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591465#issuecomment-7077748300
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the hint! You're right, `linode-api4` already exists as a separate package.

The PR now removes `linode-api` and adds an alias that automatically redirects existing users to `linode-api4`.

---

This comment was written by me in German and machine-translated.
