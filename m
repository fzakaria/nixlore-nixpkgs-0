From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchRepoProject: enble strictDeps, enable structuredAttrs
Date: Thu, 01 Oct 2026 13:09:40 +0000
Message-ID: <552754.rc4155704425@nixpkgs.nixlore.dev>
In-Reply-To: <552754.rc3835826314@nixpkgs.nixlore.dev>
References: <552754@nixpkgs.nixlore.dev> <552754.rc3835826314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552754#discussion_r4155704425
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchrepoproject/default.nix b/pkgs/build-support/fetchrepoproject/default.nix

Hmmm... I think changing it would be better, but I'm not super high stakes about it. I'm good either way.

One less function call and lookup during eval time ;) is the way I think about it
