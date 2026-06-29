From: "augustomelo" <augustomelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Migrate from fuse (2.x) to fuse3 (3.x)
Date: Mon, 29 Jun 2026 09:18:00 +0000
Message-ID: <526161.c4830850941@nixpkgs.nixlore.dev>
In-Reply-To: <526161@nixpkgs.nixlore.dev>
References: <526161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526161#issuecomment-4830850941
X-GitHub-Login: augustomelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure if the issues that I am facing on #536590 could be related to the changes mentioned here, since I see this error: 

```
vmhgfs-fuse --version
vmhgfs-fuse: version 1.6.12.0

FUSE library version 3.17.4
using FUSE kernel interface version 7.40
On calling fusermount posix_spawn failed: No such file or directory
Running 'fusermount3 --version' failed
```


setting `programs.fuse.enable = true;` doesn't solve the issue
