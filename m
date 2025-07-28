From: "Chaostheorie" <Chaostheorie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nebula: enable reloadable configuration
Date: Mon, 28 Jul 2025 01:46:43 +0000
Message-ID: <428961.c3124951889@nixpkgs.nixlore.dev>
In-Reply-To: <428961@nixpkgs.nixlore.dev>
References: <428961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428961#issuecomment-3124951889
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should be noted that this change is (when it works) not breaking. It does change the observable behavior (config in fixed place) but reload is off by default. The old behavior of "restart on any config change" remains unless `enableReload` is explicitly requested.
