From: "Naxdy" <Naxdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linphone: Can't verify certificate.
Date: Wed, 15 Oct 2025 19:00:20 +0000
Message-ID: <452331.c3407844416@nixpkgs.nixlore.dev>
In-Reply-To: <452331@nixpkgs.nixlore.dev>
References: <452331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/452331#issuecomment-3407844416
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Damn, I was hoping to be able to avoid having to package their custom mbedtls, but oh well ¯\\\_(ツ)\_/¯

Can you check if the app from [this PR](https://github.com/NixOS/nixpkgs/pull/452342) works for you?

You can build & run it with:

```
nix run "github:Naxdy/nixpkgs?ref=work/linphone-mbedtls#linphone"
```

Unfortunately my SIP provider doesn't have TLS, so I cannot check it myself.
