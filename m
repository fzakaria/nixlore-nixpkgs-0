From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/: fix various tests after #500271's dovecot changes
Date: Mon, 13 Apr 2026 12:18:24 +0000
Message-ID: <509499.c4236305694@nixpkgs.nixlore.dev>
In-Reply-To: <509499@nixpkgs.nixlore.dev>
References: <509499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509499#issuecomment-4236305694
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW you can look at what I changed in the test for Dovecot itself: https://github.com/NixOS/nixpkgs/pull/500271/changes#diff-2a8162a2fadf604ce6e9359202ce55298674516a3a4c0cdd279169b04d45b2f9

I'm going through them all right now trying to build them and seeing what's missing.

- [ ] Discourse
- [ ] alps
- [ ] rss2email
- [ ] gitlab
- [ ] prometheus-exporters
- [ ] opensmtpd
- [ ] parsedmarc
- [ ] opensmtpd-rspamd
