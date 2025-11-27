From: "stewild" <stewild@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dotnet10: not possible to run dotnet9 projects (can't find net core app 9)
Date: Thu, 27 Nov 2025 08:03:29 +0000
Message-ID: <464575.c3584610485@nixpkgs.nixlore.dev>
In-Reply-To: <464575@nixpkgs.nixlore.dev>
References: <464575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464575#issuecomment-3584610485
X-GitHub-Login: stewild
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me, explicitly setting `DOTNET_ROOT_X64` resolves this issue.

```sh
DOTNET_ROOT_X64="$DOTNET_ROOT"
```
See related discussion in dotnet/sdk#51693
