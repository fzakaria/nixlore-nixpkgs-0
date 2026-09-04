From: "cjshearer" <cjshearer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] cq-editor: init at 0.7.0
Date: Fri, 04 Sep 2026 14:29:48 +0000
Message-ID: <486070.c5541916891@nixpkgs.nixlore.dev>
In-Reply-To: <486070@nixpkgs.nixlore.dev>
References: <486070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486070#issuecomment-5541916891
X-GitHub-Login: cjshearer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! I had missed [one in a nested derivation](https://github.com/NixOS/nixpkgs/compare/9a78c91abbb1ce19282387191319198146a998b0..7c924a5a1f565cc1a1afb8f2074812dc2df69379). Not sure that it matters, but I added that as well. All derivations should have `__structuredAttrs = true`
