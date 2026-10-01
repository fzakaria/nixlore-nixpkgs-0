From: "kacper-uminski" <kacper-uminski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security.ipa: allow specifying backup server
Date: Thu, 01 Oct 2026 15:57:16 +0000
Message-ID: <568408.c5935230898@nixpkgs.nixlore.dev>
In-Reply-To: <568408@nixpkgs.nixlore.dev>
References: <568408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568408#issuecomment-5935230898
X-GitHub-Login: kacper-uminski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tested this now. I also needed to set `kdc = backupserver:88` in `/etc/krb5.conf` for each backup server. Otherwise you cannot login using them, as kerberos does not try them.
