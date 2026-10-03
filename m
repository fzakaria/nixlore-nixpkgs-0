From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkmanager: warn when both `services.dnsmasq` and `cfg.dns` are set
Date: Sat, 03 Oct 2026 18:52:00 +0000
Message-ID: <560221.c5972384978@nixpkgs.nixlore.dev>
In-Reply-To: <560221@nixpkgs.nixlore.dev>
References: <560221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560221#issuecomment-5972384978
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Asking an LLM to find a use case is a clever solution; another possible use case is binding dnsmasq and NetworkManager to different interfaces. Instead of an error, I changed this to a warning that can be disabled. It is still good to warn users who may encounter common pitfalls.
