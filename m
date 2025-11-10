From: "er0k" <er0k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aws-vault: 7.2.0 -> 7.7.5, switch to maintained fork
Date: Mon, 10 Nov 2025 18:34:51 +0000
Message-ID: <454705.c3513328783@nixpkgs.nixlore.dev>
In-Reply-To: <454705@nixpkgs.nixlore.dev>
References: <454705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454705#issuecomment-3513328783
X-GitHub-Login: er0k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dang, sorry about that. I can confirm there was a breaking change [introduced in v7.7.0](https://github.com/ByteNess/aws-vault/compare/v7.6.5...v7.7.0), still trying to sort out how to get that building correctly with the keychain backend. In the meantime I have confirmed that v7.6.5 builds and runs successfully on Darwin with CGO enabled, and appears to work with the keychain backend. 

I can put [this branch](https://github.com/NixOS/nixpkgs/compare/master...er0k:nixpkgs:aws-vault-unbreak?expand=1) up for PR to revert to v7.6.5. Or we can revert all the way back to v7.2.0. I would prefer the former to use the new fork, but I'm happy to do whatever you recommend.
