From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whois: make it read /etc/whois.conf
Date: Tue, 24 Mar 2026 02:58:31 +0000
Message-ID: <501565.c4115035673@nixpkgs.nixlore.dev>
In-Reply-To: <501565@nixpkgs.nixlore.dev>
References: <501565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501565#issuecomment-4115035673
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> From what I understand, this change makes `whois` read `/etc/whois.conf` by passing CONFIG_FILE at build time.
> 
> While this matches behavior in other distributions, I was wondering if this introduces a dependency on a mutable system path outside the Nix store.
> 
> Is this considered acceptable for this package, or should configuration ideally be handled differently in Nixpkgs?

see this https://github.com/NixOS/nixpkgs/pull/502911
