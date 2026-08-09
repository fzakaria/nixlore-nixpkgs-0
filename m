From: "scottstephens" <scottstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tpm2: register pkcs11 module with p11-kit
Date: Sun, 09 Aug 2026 13:57:05 +0000
Message-ID: <550647.c5231886003@nixpkgs.nixlore.dev>
In-Reply-To: <550647@nixpkgs.nixlore.dev>
References: <550647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550647#issuecomment-5231886003
X-GitHub-Login: scottstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know anything about pkcs11 other than what I've read in this PR, but based on that, this seems like a good idea.

A test that exercises this functionality would be a good idea. It might be possible to add this to an existing test so it doesn't require an additional VM boot when tests run.
