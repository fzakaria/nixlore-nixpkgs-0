From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsCross.s390x.hello
Date: Wed, 13 Aug 2025 15:45:29 +0000
Message-ID: <428260.c3184456220@nixpkgs.nixlore.dev>
In-Reply-To: <428260@nixpkgs.nixlore.dev>
References: <428260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428260#issuecomment-3184456220
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ignoring seems bad, especially on the Rust side where it's called `-Cforce-frame-pointers`.

The main thing I know nothing about here is `-mbackchain`, which seems to correspond to `-Ctarget-feature=+backchain` on rustc. I don't think that's enabled in #428446 though?

In any case I still think this is less urgent given that at least the basics of cross compiling Rust work fine.
