From: "Chaostheorie" <Chaostheorie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pychess: pin to python312Packages
Date: Thu, 11 Sep 2025 18:51:37 +0000
Message-ID: <442126.c3282242707@nixpkgs.nixlore.dev>
In-Reply-To: <442126@nixpkgs.nixlore.dev>
References: <442126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442126#issuecomment-3282242707
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you backport the patches that fix it? Does seem like there are too many around that issue

I could try to extract it (edit: the fix appears to be pychess/pychess#2235), but that feels like the wrong approach here.

Upstream only recently started officially displaying Python >= 3.13 support in [c717e5a7afd2842d65a3eb04053daf478d02821d](https://github.com/pychess/pychess/commit/c717e5a7afd2842d65a3eb04053daf478d02821d). As mentioned in the issue, the best approach likely is to ask upstream to cut a new release (with support for >= 3.13) and pin `pychess` to the supported Python version for `1.0.5` until then.

edit: I have created https://github.com/pychess/pychess/issues/2382 for now
