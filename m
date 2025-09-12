From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.ament-lint-jazzy: init at 0.17.3-1
Date: Fri, 12 Sep 2025 12:59:58 +0000
Message-ID: <439986.c3285200590@nixpkgs.nixlore.dev>
In-Reply-To: <439986@nixpkgs.nixlore.dev>
References: <439986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439986#issuecomment-3285200590
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Accordingly, I don't understand what your problem is with me not using fetchPypi ...

Sorry, I misread your comment. I didn't want to say that you should use `fetchPypi`. I meant that if somebody wants to install `ament-lint`, they can do it from PyPI where they cannot select from `ament-lint-humble`, `ament-lint-jazzy` etc. I think that in nixpkgs, we can follow what they do on PyPI and have just one version of `ament-lint` or do it ROS compatible and have `rosPackages.jazzy.ament-lint`.
