From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.deep-ep: init at 1.2.1
Date: Mon, 30 Mar 2026 22:49:08 +0000
Message-ID: <505029.c4158635700@nixpkgs.nixlore.dev>
In-Reply-To: <505029@nixpkgs.nixlore.dev>
References: <505029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505029#issuecomment-4158635700
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Unfortunately no, 7.5 is not supported. And <9.0 support is best-effort.
>
> Then default to torch.cudaCap minus 7.5?

I'm not too keen on this:
- Some features are disabled when you build deepEP with capabilities older than 9.0, so we would give a subpar package by default
- I expect all users of this package to be overriding (and in general paying close attention to) their `cudaCapabilities`.
