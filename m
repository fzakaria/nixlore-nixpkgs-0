From: "dvn0" <dvn0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] wolfssl: drop
Date: Mon, 30 Mar 2026 15:01:28 +0000
Message-ID: <504471.c4155743204@nixpkgs.nixlore.dev>
In-Reply-To: <504471@nixpkgs.nixlore.dev>
References: <504471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504471#issuecomment-4155743204
X-GitHub-Login: dvn0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW I'd rather see the optional support stay in nixpkgs and only change the packages that default to wolfssl, as necessary. Moving from gplv2 -> gplv3 unceremoniously is indeed kind of reckless, but does not warrant removing it as an option, in my opinion.
