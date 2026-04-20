From: "sotormd" <sotormd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lufus: init at 1.0.0b1.1
Date: Mon, 20 Apr 2026 14:03:14 +0000
Message-ID: <511467.r4140639254@nixpkgs.nixlore.dev>
In-Reply-To: <511467@nixpkgs.nixlore.dev>
References: <511467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511467#pullrequestreview-4140639254
X-GitHub-Login: sotormd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Runtime dependency checks don't seem to be satisfied:

```
> Checking runtime dependencies for lufus-1.0.1b1-py3-none-any.whl
>   - psutil>=7.2.2 not satisfied by version 7.2.1
>   - pyqt6>=6.10.2 not satisfied by version 6.9.0
>   - platformdirs>=4.9.4 not satisfied by version 4.5.1
```
