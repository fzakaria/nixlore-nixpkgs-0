From: "amusingimpala75" <amusingimpala75@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: allow withXwidgets when on darwin with NS
Date: Wed, 20 Aug 2025 04:06:50 +0000
Message-ID: <435130.c3204114427@nixpkgs.nixlore.dev>
In-Reply-To: <435130@nixpkgs.nixlore.dev>
References: <435130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435130#issuecomment-3204114427
X-GitHub-Login: amusingimpala75
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Although looking at it again `emacs-nox` should be `noGui` and trap there anyways. I probably just wrote a bad guard, in which case your PR looks good. I can try it out tomorrow
