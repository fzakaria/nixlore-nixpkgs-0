From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sbb-tui: init at 1.13.4
Date: Wed, 22 Apr 2026 09:06:56 +0000
Message-ID: <511553.c4294950647@nixpkgs.nixlore.dev>
In-Reply-To: <511553@nixpkgs.nixlore.dev>
References: <511553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511553#issuecomment-4294950647
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @drupol , I changed what you requested.

But I'm a bit lost. I tried rebuild the program on my laptop. It did not work. It gave the error
```
error: output '/nix/store/fiys0j03f496hv5xydvbcqfpqz963ll6-sbb-tui-1.13.4' is not allowed to refer to the following paths:
         /nix/store/iddfsiin06wvha5n6mrznhsm3jbn0vzf-go-1.25.8
```

Even, the deriviation from two days ago, which worked, now refuses to build. So I don't know if it is a problem on my nixos configuration or with the `package.nix` itself.
