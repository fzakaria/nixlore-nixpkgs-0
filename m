From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linphone: Can't verify certificate.
Date: Wed, 15 Oct 2025 19:17:30 +0000
Message-ID: <452331.c3407923893@nixpkgs.nixlore.dev>
In-Reply-To: <452331@nixpkgs.nixlore.dev>
References: <452331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/452331#issuecomment-3407923893
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That was fast. The PR fixes it for me.

It is quite possible that we could get by with openssl. Most likely just need to get root certs set up or something like that. Unfortunate that the log doesn't give the exact error.

Since this happens before any authentication you can probably just point at the provider I am using and you can see if the error is the TLS verification or if you get further to an authentication failure.
