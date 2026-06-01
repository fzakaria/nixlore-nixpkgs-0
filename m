From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dhparams: deprecate, schedule removal
Date: Mon, 01 Jun 2026 09:27:57 +0000
Message-ID: <513396.c4591268038@nixpkgs.nixlore.dev>
In-Reply-To: <513396@nixpkgs.nixlore.dev>
References: <513396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513396#issuecomment-4591268038
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another usage of `security.dhparams` in `services.dovecot2`: https://github.com/NixOS/nixpkgs/blob/98ff3f9af2684f6136c24beef08f5e2033fc5389/nixos/modules/services/mail/dovecot.nix#L627-L630 was removed in https://github.com/NixOS/nixpkgs/commit/d49db5bd9653c04dab56e3b2255e518c381f3b1d#diff-590654af8fe290ca01b1cf17e24fe3e8117b60281cbccba15b1b3ee556520509R226
