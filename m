From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: anyrun: version 25.9.0 - no search results, plugins don't load
Date: Sat, 13 Sep 2025 19:14:46 +0000
Message-ID: <442137.c3288748419@nixpkgs.nixlore.dev>
In-Reply-To: <442137@nixpkgs.nixlore.dev>
References: <442137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442137#issuecomment-3288748419
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know about anyrun's nix flake, but nixpkgs package had plugins being installed as recently as 2 days ago.

```
$ ls /nix/store/972lpf85659yz7vbzkzzsr7rfh57yly9-anyrun-25.9.0/*
/nix/store/972lpf85659yz7vbzkzzsr7rfh57yly9-anyrun-25.9.0/bin:
anyrun

/nix/store/972lpf85659yz7vbzkzzsr7rfh57yly9-anyrun-25.9.0/lib:
libapplications.so  libniri_focus.so  librink.so   libsymbols.so
libdictionary.so    libnix_run.so     libshell.so  libtranslate.so
libkidex.so         librandr.so       libstdin.so  libwebsearch.so

/nix/store/972lpf85659yz7vbzkzzsr7rfh57yly9-anyrun-25.9.0/share:
doc
```
