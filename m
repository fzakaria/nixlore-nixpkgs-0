From: "DrymarchonShaun" <DrymarchonShaun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] millennium: init at 3.6.2
Date: Fri, 10 Jul 2026 18:44:53 +0000
Message-ID: <538226.c4938463877@nixpkgs.nixlore.dev>
In-Reply-To: <538226@nixpkgs.nixlore.dev>
References: <538226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538226#issuecomment-4938463877
X-GitHub-Login: DrymarchonShaun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd rather see a separate `steamWithMillenium` package that is just an override of `steam`

I'm not quite sure how I'd inherit all the `extra*` values from the steam package, as well as accept them in `steamWithMillennium.override { }` and add the millennium stuff, all without clobbering any of them.
