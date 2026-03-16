From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] dovecot: init at 2.4.2, nixos/dovecot: support 2.4
Date: Mon, 16 Mar 2026 16:55:36 +0000
Message-ID: <488676.c4069155949@nixpkgs.nixlore.dev>
In-Reply-To: <488676@nixpkgs.nixlore.dev>
References: <488676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488676#issuecomment-4069155949
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have a few changes that have been sitting on my laptop for a while, I'll figure out a way to get them in your PR ~tomorrow evening

Thank you!

> deprecate old module options

So far, they've been removed right away along with the RFC42 change. It might be possible to keep them and implement them on top of the new settings option, for 2.3 only. I don't know if the effort is worth it.
