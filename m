From: "i-am-logger" <i-am-logger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moxnotify: init at 0.1.0
Date: Mon, 06 Oct 2025 04:42:10 +0000
Message-ID: <448405.c3369904914@nixpkgs.nixlore.dev>
In-Reply-To: <448405@nixpkgs.nixlore.dev>
References: <448405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448405#issuecomment-3369904914
X-GitHub-Login: i-am-logger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@CHN-beta Thank you for the review feedback! ✅ 

I've updated the package to use `env.LIBCLANG_PATH` instead of the direct assignment, which is indeed the more idiomatic way to set environment variables in nixpkgs.

Changed:
```nix
LIBCLANG_PATH = "${libclang.lib}/lib";
```
To:
```nix
env.LIBCLANG_PATH = "${libclang.lib}/lib";
```

The fix has been committed and should address your concern about proper environment variable handling.
