From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.vim-clap: don't build xtask
Date: Mon, 11 Aug 2025 14:39:23 +0000
Message-ID: <432828.r3106212990@nixpkgs.nixlore.dev>
In-Reply-To: <432828@nixpkgs.nixlore.dev>
References: <432828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432828#pullrequestreview-3106212990
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

question: Is this actually necessary?

I had a look [at the Cargo.toml](https://github.com/liuchengxu/vim-clap/blob/master/Cargo.toml) and it specifies:

```toml
[workspace]
default-members = ["crates/maple"]
```

So if not specifying any packages, cargo should just build the `maple` package.
