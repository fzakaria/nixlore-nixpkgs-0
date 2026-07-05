From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spice-vdagent: add patch for gcc 16
Date: Sun, 05 Jul 2026 15:09:53 +0000
Message-ID: <538568.c4886506956@nixpkgs.nixlore.dev>
In-Reply-To: <538568@nixpkgs.nixlore.dev>
References: <538568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538568#issuecomment-4886506956
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nevermind, MR was already accepted. switched to `fetchpatch`ing, since it seems there's less risk of an unused `-Wno-error` flag just sitting in Nixpkgs in perpetuity that way.
