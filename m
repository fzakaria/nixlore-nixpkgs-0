From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remotebox: 3.6 -> 3.7
Date: Tue, 26 Aug 2025 14:22:53 +0000
Message-ID: <437106.c3224390641@nixpkgs.nixlore.dev>
In-Reply-To: <437106@nixpkgs.nixlore.dev>
References: <437106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437106#issuecomment-3224390641
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remotebox seems to be missing a dependency on the perl Gtk3 bindings. 

```
Can't locate Gtk3.pm in @INC (you may need to install the Gtk3 module) (@INC entries checked: /nix/store/qpjyfjb09zcczrs44afly8dh9ks3zacz-perl-5.40.0/lib/perl5/site_perl/5.40.0/x86_64-linux
```
Also applies to the current version. Given it has no maintainers, maybe it should be dropped?
