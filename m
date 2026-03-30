From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42), redux
Date: Mon, 30 Mar 2026 16:51:27 +0000
Message-ID: <500271.c4156550721@nixpkgs.nixlore.dev>
In-Reply-To: <500271@nixpkgs.nixlore.dev>
References: <500271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500271#issuecomment-4156550721
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Jappie3 re https://github.com/NixOS/nixpkgs/pull/500271#issuecomment-4141250240: Good point, that default is bogus. I'd just set it to /tmp/dovecot-%{user|username|lower} which is what I have in my configuration – that is writable by whichever user, virtual users or not, and dovecot has a private /tmp anyway so it won't clog the global one.
