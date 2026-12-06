From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: use `ssl_encrypted_hello_key` for Angie
Date: Sun, 06 Dec 2026 19:34:15 +0000
Message-ID: <597628.r6212726821@nixpkgs.nixlore.dev>
In-Reply-To: <597628@nixpkgs.nixlore.dev>
References: <597628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597628#pullrequestreview-6212726821
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And they can't do what the reference implementation does?

I'm genuinely not a fan. nginx is already a pretty large module and if we start supporting >1 flavor, this is going to turn into a maintenance nightmare.
