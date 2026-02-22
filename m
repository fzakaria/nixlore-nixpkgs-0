From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking issue] Removing python2 leftovers
Date: Sun, 22 Feb 2026 23:33:01 +0000
Message-ID: <479927.c3941916297@nixpkgs.nixlore.dev>
In-Reply-To: <479927@nixpkgs.nixlore.dev>
References: <479927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479927#issuecomment-3941916297
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's take xdg-open from xdg-utils which is 1200 lines long. It is close to impossible to figure out all the tools and binaries it may require and with things leaking from desktops and defaults tools into PATH, it is pretty easy to get it wrong.
Removing the resholve tool and replacing it with makeWrapper would be comparable to replacing an advanced technology with a stone cone.
Also it is not on resholve which requires Python 2, but oil library which uses it in the background.
