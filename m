From: "luochen1990" <luochen1990@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bambu-studio: cannot login
Date: Tue, 10 Mar 2026 08:24:44 +0000
Message-ID: <498307.c4029554623@nixpkgs.nixlore.dev>
In-Reply-To: <498307@nixpkgs.nixlore.dev>
References: <498307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498307#issuecomment-4029554623
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having same issue, and I find that there is dynamic downloaded so, which might cause issues: 

```
ldd ~/.config/BambuStudio/plugins/libbambu_networking.so
```
