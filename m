From: "posch" <posch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nfs-client: add dns_resolver entry to request-key.conf
Date: Mon, 03 Nov 2025 10:21:00 +0000
Message-ID: <455207.r3410342687@nixpkgs.nixlore.dev>
In-Reply-To: <455207@nixpkgs.nixlore.dev>
References: <455207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455207#pullrequestreview-3410342687
X-GitHub-Login: posch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Addition of dns_resolver to default config is reasonable, and exists on other OSs (e.g. RHEL). Switching environment.etc."request-key.conf" from "source" to "text" also makes sense, as request-key.conf is not specific to NFS, and with "text" other modules could add their config. Users have means to extend, disable and overwrite the config.

Reviewed-by: posch <posch@users.noreply.github.com>
