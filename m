From: "stapelberg" <stapelberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: frigate
Date: Sat, 15 Nov 2025 13:46:40 +0000
Message-ID: <461064.c3536503926@nixpkgs.nixlore.dev>
In-Reply-To: <461064@nixpkgs.nixlore.dev>
References: <461064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461064#issuecomment-3536503926
X-GitHub-Login: stapelberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for this tip! I’ll wait until that’s cleaned up then.

Just out of curiosity: Should I see these different versions in the core dump? Because when I look, I only see Protobuf 33.0:

```
(gdb) info sharedlib protobuf
From                To                  Syms Read   Shared Object Library
0x00007ffee4ca0bc0  0x00007ffee4eb41f2  Yes (*)     /nix/store/rrmjd8zlqff5w2cby83ddrnsanhggs6k-protobuf-33.0/lib/libprotobuf.so.33.0.0
0x00007ffee7cdc040  0x00007ffee7cdc3bb  Yes (*)     /nix/store/rrmjd8zlqff5w2cby83ddrnsanhggs6k-protobuf-33.0/lib/libutf8_validity.so.33.0.0
0x00007ffdb5fab880  0x00007ffdb5fe4dbe  Yes (*)     /nix/store/s39jk0ciw7ibkfz0ib33jgwmcsbf9kkm-python3.13-protobuf-6.33.0/lib/python3.13/site-packages/google/_upb/_message.cpython-313-x86_64-linux-gnu.so
(*): Shared library is missing debugging information.
(gdb) 
```
