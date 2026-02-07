From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixbld wrong UID assignment according to login.defs
Date: Sat, 07 Feb 2026 15:15:03 +0000
Message-ID: <487759.c3864681989@nixpkgs.nixlore.dev>
In-Reply-To: <487759@nixpkgs.nixlore.dev>
References: <487759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/487759#issuecomment-3864681989
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My `login.defs` is the standard one. I never changed it. Are you sure that the default value should be `29999`?

According to the Linux official documentation is `60000`: https://man7.org/linux/man-pages/man5/login.defs.5.html
```
       UID_MAX (number), UID_MIN (number)
           Range of user IDs used for the creation of regular users by
           useradd or newusers.

           The default value for UID_MIN (resp.  UID_MAX) is 1000 (resp.
           60000).
```
