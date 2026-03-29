From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Remove aes_generic usage
Date: Sun, 29 Mar 2026 22:20:05 +0000
Message-ID: <504812.c4151203266@nixpkgs.nixlore.dev>
In-Reply-To: <504812@nixpkgs.nixlore.dev>
References: <504812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504812#issuecomment-4151203266
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How is this not an option that we are removing?

The option is `boot.initrd.luks.cryptoModules`, which still exists in this change. The default value of that option is being changed here, but the option itself still exists.
