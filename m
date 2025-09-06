From: "MurtadhaInit" <MurtadhaInit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: age
Date: Sat, 06 Sep 2025 11:54:05 +0000
Message-ID: <440519.c3261944964@nixpkgs.nixlore.dev>
In-Reply-To: <440519@nixpkgs.nixlore.dev>
References: <440519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440519#issuecomment-3261944964
X-GitHub-Login: MurtadhaInit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like a bit flip:
> 
> ```
> $ python3 -c 'print(bin(ord("\'") ^ ord("/")))'
> 0b1000
> ```

I think you might be correct. Because, I don't know how or why, but just restarting the system has somehow fixed that error (nothing else was changed).

Anyways, thanks everyone for trying to help. The error message was a bit bizarre and I didn't think to try anything else beforehand. But things seem to be working now.

Cheers
