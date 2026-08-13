From: "Gskartwii" <Gskartwii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "minimal-bootstrap.glibc: 2.42 -> 2.44"
Date: Thu, 13 Aug 2026 19:48:35 +0000
Message-ID: <552117.c5285626641@nixpkgs.nixlore.dev>
In-Reply-To: <552117@nixpkgs.nixlore.dev>
References: <552117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552117#issuecomment-5285626641
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe we need a follow up PR with some nix logic or a quick script that checks that packages in minimal-bootstrap are <= to the versions in stdenv/top-level?

Sounds like a good idea. It seems top-level patchelf has always been from the older 0.15 release series as opposed to minimal-bootstrap's patchelf, which was initially 0.17, for instance.
