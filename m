From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unzip: Do not do extension-based unpack detection
Date: Thu, 15 Oct 2026 21:43:10 +0000
Message-ID: <574500.c6202898071@nixpkgs.nixlore.dev>
In-Reply-To: <574500@nixpkgs.nixlore.dev>
References: <574500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574500#issuecomment-6202898071
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did more testing and I think it's ok. Anything unzippable that the user doesn't want to immediately unpack should already have `dontUnpack = true;`
