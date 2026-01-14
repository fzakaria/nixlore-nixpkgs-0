From: "n3tshift" <n3tshift@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: compile and install contrib GTK3 askpass
Date: Wed, 14 Jan 2026 17:39:06 +0000
Message-ID: <479786.c3750786892@nixpkgs.nixlore.dev>
In-Reply-To: <479786@nixpkgs.nixlore.dev>
References: <479786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479786#issuecomment-3750786892
X-GitHub-Login: n3tshift
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks for having a look @numinit

> I don't think we should because we try to avoid unnecessary dependencies with openssh.

understood. in that case, would a separate package like in the PR linked initially be better then?

> (That being said, this is a nice askpass, and I'm wondering if we can do something like symlinking it in with a separate derivation like your other PR if we'd like it to be a default. I'm just not sure we want to add a gtk3 dependency into minimal, FWIW).

yeah, that makes sense. if that's the way forward, i am afraid i don't have the knowledge that's needed to do that on the immediate though but will try to do some reading and play with that
