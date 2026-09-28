From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] matrix-tuwunel: 1.9.1 -> 1.9.3
Date: Mon, 28 Sep 2026 19:41:55 +0000
Message-ID: <567195.c5877166202@nixpkgs.nixlore.dev>
In-Reply-To: <567195@nixpkgs.nixlore.dev>
References: <567195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567195#issuecomment-5877166202
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
          >   = note: some arguments are omitted. use `--verbose` to show all linker arguments
         >   = note: Undefined symbols for architecture arm64:
         >             "typeinfo for rocksdb::Customizable", referenced from:
         >                 typeinfo for rocksdb::EventListener in librust_librocksdb_sys-d12fed7a65386580.rlib(106c13935b653ce5-c_api_extensions.o)
         >           ld: symbol(s) not found for architecture arm64
         >           clang: error: linker command failed with exit code 1 (use -v to see invocation)
```
Is this new?
