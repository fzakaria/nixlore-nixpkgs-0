From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42), redux
Date: Thu, 26 Mar 2026 12:34:52 +0000
Message-ID: <500271.c4134342529@nixpkgs.nixlore.dev>
In-Reply-To: <500271@nixpkgs.nixlore.dev>
References: <500271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500271#issuecomment-4134342529
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> With the latest updates and `sieve.pipeBins` set I now run into
>  ...

Argh, that’s what I get for not replacing optional with mkIf there. Can’t test right now, but should be fixed.
