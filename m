From: "friedow" <friedow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] betterleaks: init at 1.1.1
Date: Mon, 16 Mar 2026 20:39:19 +0000
Message-ID: <500481.r3956540842@nixpkgs.nixlore.dev>
In-Reply-To: <500481@nixpkgs.nixlore.dev>
References: <500481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500481#pullrequestreview-3956540842
X-GitHub-Login: friedow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Packageging wise LGTM.

Sidenote:
> remove $out/etc/gitleaks.toml: https://github.com/NixOS/nixpkgs/pull/466763#discussion_r2942175664

Someone will sooner or later want to extend the default config of this package with *just one more rule*TM. This is why I added the default config to the outputs of the gileaks package. Maybe it makes sense to do the same here with the https://github.com/betterleaks/betterleaks/blob/main/config/betterleaks.toml instead.
