From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mumble: 1.5.939 -> 1.6.0-alpha2
Date: Tue, 17 Mar 2026 10:27:06 +0000
Message-ID: <495932.c4073900060@nixpkgs.nixlore.dev>
In-Reply-To: <495932@nixpkgs.nixlore.dev>
References: <495932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495932#issuecomment-4073900060
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the scion build apparently breaks all the time anyway, the mantainer told me not to worry - so I guess its ok?

Yeah, that broke before, but from your report it looks like it's broken on Darwin in general. Maybe we should mark it as broken or remove Darwin from supported architectures?

Anyway. Great, thank you 🙂
