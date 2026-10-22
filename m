From: "joshzcold" <joshzcold@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] riptide: init at 0.7.0
Date: Thu, 22 Oct 2026 17:47:26 +0000
Message-ID: <577470.c6347382374@nixpkgs.nixlore.dev>
In-Reply-To: <577470@nixpkgs.nixlore.dev>
References: <577470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577470#issuecomment-6347382374
X-GitHub-Login: joshzcold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RossSmyth To answer your question better in the previous PR. https://github.com/NixOS/nixpkgs/pull/576938#discussion_r4341080004

no, the Chromium build only changes through a riptide release, since CEF is pinned by the cef crate. A weekly workflow opens an upstream PR as soon as a new cef crate is published; I merge it and cut a patch release, then open the nixpkgs update myself (nix-update can't bump the CEF pins), aiming for within a week of the crate release
