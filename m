From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] cygwin: add as a cross-compilation target, and get hello to build
Date: Mon, 22 Sep 2025 18:17:25 +0000
Message-ID: <444470.r3254392938@nixpkgs.nixlore.dev>
In-Reply-To: <444470@nixpkgs.nixlore.dev>
References: <444470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444470#pullrequestreview-3254392938
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Brief look, didn't look at any of the patches of some of the more nitty-gritty compiler stuff.

Lots of non-trivial patches. I definitely agree on upstreaming as much as possible. 

Think it is probably worth making a sub-pkgset of `window` to put all the Cygwin stuff. So if `windows/cygwin/default.nix` is pkgset. would make it much more clear what is for Cygwin.
