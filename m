From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [backport 26.05] nixos/nginx: prefer P-384 over X25519 and P-256
Date: Fri, 04 Dec 2026 21:10:13 +0000
Message-ID: <597656.c7424326619@nixpkgs.nixlore.dev>
In-Reply-To: <597656@nixpkgs.nixlore.dev>
References: <597656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597656#issuecomment-7424326619
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not totally sure whether we want to backport the

```
ssl_prefer_server_ciphers off;
```
line as well
