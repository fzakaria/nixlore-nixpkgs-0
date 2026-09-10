From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dbus: fix "ignoring duplicate name" errors
Date: Thu, 10 Sep 2026 19:40:54 +0000
Message-ID: <549241.c5624426946@nixpkgs.nixlore.dev>
In-Reply-To: <549241@nixpkgs.nixlore.dev>
References: <549241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549241#issuecomment-5624426946
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a very similar proposal for polkit in https://github.com/NixOS/nixpkgs/pull/481862, and so far i have been scared about fixing all the modules that use `environment.systemPackages` as a dump for everything. In principle i approve of making these more expressive, to not pollute `$PATH` and generally avoid some problems. Question is whether the cost of a (admittedly one-time) cleanup fixing all the modules is outweighed by these benefits.
