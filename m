From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42), redux
Date: Thu, 02 Apr 2026 12:18:59 +0000
Message-ID: <500271.c4177435576@nixpkgs.nixlore.dev>
In-Reply-To: <500271@nixpkgs.nixlore.dev>
References: <500271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500271#issuecomment-4177435576
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That won't work, this has to be statically known or at least before the configuration file is loaded since these modules presumably extends the configuration syntax :^)

I'll figure something out.
