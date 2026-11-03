From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onion-lang: init at 0.2.7
Date: Tue, 03 Nov 2026 13:52:00 +0000
Message-ID: <431664.c6605603809@nixpkgs.nixlore.dev>
In-Reply-To: <431664@nixpkgs.nixlore.dev>
References: <431664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431664#issuecomment-6605603809
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review!  The description is now "Functional programming language", and the commit's author and committer emails match.

The hello world in the README on main follows upstream's development branch, which is at 0.4.0.  This packages v0.2.7, the last version tagged on GitHub; the 0.3 releases exist only on crates.io (sjrsjz/onion-lang#2).  The v0.2.7 README writes the import as `@required stdlib;` without quotes, and that hello world works with this package:

```console
$ onion run hello.onion
Hello, Onion World!
```
