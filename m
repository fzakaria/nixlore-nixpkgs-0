From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.geoarrow-rust: init at 0.6.1
Date: Sun, 17 May 2026 16:04:37 +0000
Message-ID: <519849.c4471311950@nixpkgs.nixlore.dev>
In-Reply-To: <519849@nixpkgs.nixlore.dev>
References: <519849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519849#issuecomment-4471311950
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Few consideration based on [comments](https://github.com/geoarrow/geoarrow-rs/pull/1443#issuecomment-4462153295):
> 
>     * Name this as `unstable-version` based of `rust-v0.8.0` as we are building the python bindings directly from rust release and there is no official python tag/release (pypi) for that version.
> 
>     * The maintainer suggests we use `py-v0.6.1`  which is already 7 months old and I don't see the point, as the internal dependencies have been updated for both rust and python packages since then, it seems logical to me that there should have been a python package release.
> 
> 
> Any suggestion ? @GaetanLepage @kirillrdy

From my understanding, we should package whatever they claim is the latest stable Python release, i.e. 0.6.1 at the time of writing. So let's go with that.
