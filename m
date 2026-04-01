From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42), redux
Date: Wed, 01 Apr 2026 01:40:36 +0000
Message-ID: <500271.c4166845880@nixpkgs.nixlore.dev>
In-Reply-To: <500271@nixpkgs.nixlore.dev>
References: <500271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500271#issuecomment-4166845880
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Edit: Found one remaining `dovecot` referenced leaked into `systemPackages`.

I’m really interested in reverting the change that made the dovecot module load plugins from systemPackages – it was a nonsensical change that just causes problems and solves none and I vehemently argued against it at the time it was merged. Guess this is another thing that can accidentally go wrong as a result.

Might be best to do this now while we’re doing breaking changes, actually.
