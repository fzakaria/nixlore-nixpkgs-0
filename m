From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awscli2: 2.27.61 -> 2.28.1
Date: Sat, 02 Aug 2025 17:49:07 +0000
Message-ID: <430200.c3146639973@nixpkgs.nixlore.dev>
In-Reply-To: <430200@nixpkgs.nixlore.dev>
References: <430200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430200#issuecomment-3146639973
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added 

```nix
  disabledTests = [
    # Requires networking (socket binding not possible in sandbox)
    "test_is_socket"
    "test_is_special_file_warning"
  ];
```

to disable failing tests in sandboxed mode for darwin (socket binding not available in sandbox mode).
