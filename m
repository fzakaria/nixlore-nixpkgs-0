From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coqPackages.QuickChick: clean up old versions that are no longer exposed
Date: Tue, 21 Jul 2026 13:49:50 +0000
Message-ID: <538060.c5034860241@nixpkgs.nixlore.dev>
In-Reply-To: <538060@nixpkgs.nixlore.dev>
References: <538060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538060#issuecomment-5034860241
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you can also remove the versions for Coq 8.7 and Coq 8.8: the first one does not evaluates (because mathcomp-boot is at 1.11 for Coq 8.7) and the second one fails to build.
