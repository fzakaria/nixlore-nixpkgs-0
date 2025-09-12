From: "silvanshade" <silvanshade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: davinci-resolve (failure to build tbb)
Date: Fri, 12 Sep 2025 16:41:00 +0000
Message-ID: <442409.c3286021042@nixpkgs.nixlore.dev>
In-Reply-To: <442409@nixpkgs.nixlore.dev>
References: <442409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442409#issuecomment-3286021042
X-GitHub-Login: silvanshade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this doing something with a 32-bit build?

If this is a new error it might be related to https://github.com/NixOS/nixpkgs/pull/441832 based on this part from the error snippet:

```
> make[1]: Leaving directory '/build/source/build/linux_ia32_gcc_cc14.3.0_libc2.40_kernel6.16.5_release'
```

@NyCodeGHG can you take a look?
