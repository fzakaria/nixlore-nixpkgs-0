From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pbc: init at 1.0.0
Date: Mon, 01 Sep 2025 10:13:57 +0000
Message-ID: <439102.c3241768645@nixpkgs.nixlore.dev>
In-Reply-To: <439102@nixpkgs.nixlore.dev>
References: <439102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439102#issuecomment-3241768645
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

You have miss other change on my file.

Better to change meta to :

```
meta = {
    description = "Pairing-based cryptography library by Stanford";
    homepage = "https://crypto.stanford.edu/pbc/";
    license = lib.licenses.lgpl3Only;
    maintainers = with lib.maintainers; [ tphanir ]
  };
```

Best Regards
