From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goofcord: 1.7.1 -> 2.2.0
Date: Sun, 08 Feb 2026 19:00:20 +0000
Message-ID: <487177.c3867990277@nixpkgs.nixlore.dev>
In-Reply-To: <487177@nixpkgs.nixlore.dev>
References: <487177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487177#issuecomment-3867990277
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Can Venbind and Venmic be built separately instead of using the ones provided in the binary?
> 
> It seems that GoofCord doesn’t have instructions on how to swap in externally built Venbind/Venmic at runtime. Therefore, if we want to use system-built Venbind/Venmic, we’ll need to patch the project in some way to make it load system paths.

The native modules are imported from "/assets/native", so if you place them there with correct filenames it should just work according to Goofcord developers.
