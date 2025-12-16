From: "nioncode" <nioncode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] linphone: fix sdk hash
Date: Tue, 16 Dec 2025 15:47:36 +0000
Message-ID: <471087.c3661214435@nixpkgs.nixlore.dev>
In-Reply-To: <471087@nixpkgs.nixlore.dev>
References: <471087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471087#issuecomment-3661214435
X-GitHub-Login: nioncode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fwiw, I tried to build this like 20 times today and never had any luck (because of the error `Unable to checkout refs/tags/5.4.67`). I built it just now and it worked fine with this PR (i.e. the fix for the hash worked for me).

So at least it seems to fix the problems in some cases. Should we still merge this then?
