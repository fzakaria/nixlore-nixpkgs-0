From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] fetchFromGitHub: pass `owner`, `repo`, `rev`, `tag` to `mkDerivation` and make `rev` and `tag` overridable with `<pkg>.overrideAttrs`
Date: Fri, 07 Nov 2025 16:52:21 +0000
Message-ID: <456751.c3503637612@nixpkgs.nixlore.dev>
In-Reply-To: <456751@nixpkgs.nixlore.dev>
References: <456751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456751#issuecomment-3503637612
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke fetchgit with prefer-remote-fetch but that will also be fixed in #457313 most likely.
