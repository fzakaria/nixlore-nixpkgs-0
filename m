From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llfuse breaks with fuse3
Date: Wed, 20 May 2026 06:17:40 +0000
Message-ID: <522000.c4495156315@nixpkgs.nixlore.dev>
In-Reply-To: <522000@nixpkgs.nixlore.dev>
References: <522000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/522000#issuecomment-4495156315
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
-Wno-implicit-fallthrough -Wno-unused-parameter
       > src/pyfuse3/__init__.c:1178:10: fatal error: 'linux/fs.h' file not found
       >  1178 | #include <linux/fs.h>
       >       |          ^~~~~~~~~~~~
       > 1 error generated.
```
looks like a pretty hard dep unfortunately
