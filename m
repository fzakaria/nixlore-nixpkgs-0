From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkmanager: warn when both `services.dnsmasq` and `cfg.dns` are set
Date: Thu, 24 Sep 2026 18:07:41 +0000
Message-ID: <560221.r5308289065@nixpkgs.nixlore.dev>
In-Reply-To: <560221@nixpkgs.nixlore.dev>
References: <560221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560221#pullrequestreview-5308289065
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good catch! I'm also curious about the use cases because I can't really imagine why you'd want two processes of `dnsmasq` running, but if there's a valid concern hopefully it can be considered.
