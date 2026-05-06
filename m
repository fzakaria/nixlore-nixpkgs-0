From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: disable deprecated `CRYPTO_USER_API`
Date: Wed, 06 May 2026 18:16:32 +0000
Message-ID: <515048.c4390775154@nixpkgs.nixlore.dev>
In-Reply-To: <515048@nixpkgs.nixlore.dev>
References: <515048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515048#issuecomment-4390775154
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More info on IWD: https://lore.kernel.org/linux-crypto/bcbbef00-5881-421b-8892-7be6c04b832d@gmail.com/

cryptsetup appears to also use it for some features: https://lore.kernel.org/linux-crypto/5dd3be22-13fb-41fb-b469-1ae6472200b1@gmail.com/

There's also talk about guarding AF_ALG behind a capability.
