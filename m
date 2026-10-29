From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harmonia: use system zstd and sqlite
Date: Thu, 29 Oct 2026 17:52:00 +0000
Message-ID: <580583.c6504254780@nixpkgs.nixlore.dev>
In-Reply-To: <580583@nixpkgs.nixlore.dev>
References: <580583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580583#issuecomment-6504254780
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see this being used in other rust packages:

```
  env = {
    ZSTD_SYS_USE_PKG_CONFIG = true;
    LIBSQLITE3_SYS_USE_PKG_CONFIG = true;
  };
```

check the `garage` package.
