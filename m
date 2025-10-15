From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki-utils.buildAnkiAddon: add configFile option to withConfig
Date: Wed, 15 Oct 2025 12:49:17 +0000
Message-ID: <447208.c3406263348@nixpkgs.nixlore.dev>
In-Reply-To: <447208@nixpkgs.nixlore.dev>
References: <447208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447208#issuecomment-3406263348
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> and as I explained [here](https://github.com/NixOS/nixpkgs/issues/447179#issuecomment-3383891197), may not be a good solution there

Forgot to reply, but the version thing is completely orthogonal to this issue. The problem is that there is currently no way to load a *pre-made*/*built-in* theme in `recolor` without relying on IFD. So even if the issue with the version attribute is fixed, this remains a problem.

While this may be a bit of a niche option, I think the ability to pass a raw file as a config still makes sense in the greater picture.
