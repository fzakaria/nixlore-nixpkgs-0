From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python314Packages.guidata: enable python 3.14
Date: Wed, 15 Jul 2026 15:54:01 +0000
Message-ID: <542269.c4982603234@nixpkgs.nixlore.dev>
In-Reply-To: <542269@nixpkgs.nixlore.dev>
References: <542269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542269#issuecomment-4982603234
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build due to qtwebengine failing to build. Dependency chain is `guidata -> pyqt6 -> qtwebengine`.

`guidata` is pure Python, I doubt it will have Darwin specific issues, and in the worst case we can solve them later.
