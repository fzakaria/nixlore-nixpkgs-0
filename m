From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.nginx: fix build
Date: Thu, 27 Aug 2026 19:16:49 +0000
Message-ID: <557113.c5444081600@nixpkgs.nixlore.dev>
In-Reply-To: <557113@nixpkgs.nixlore.dev>
References: <557113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557113#issuecomment-5444081600
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

devpi is broken for totally different reason:
```
       > Checking runtime dependencies for devpi_server-6.19.2-py3-none-any.whl
       >   - setuptools<=81 not satisfied by version 83.0.0
       For full logs, run:
```
