From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ustreamer: add withPython option
Date: Sun, 03 Aug 2025 12:59:40 +0000
Message-ID: <430471.c3148408523@nixpkgs.nixlore.dev>
In-Reply-To: <430471@nixpkgs.nixlore.dev>
References: <430471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430471#issuecomment-3148408523
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package is 52 bits bigger with python support.
So yes I can enable it by default !

```
$ \du /nix/store/rpg7i2km6wbil39gskh5nn3pwjh92wjn-ustreamer-6.39                                                                                                                                                                    
920     /nix/store/rpg7i2km6wbil39gskh5nn3pwjh92wjn-ustreamer-6.39/bin
104     /nix/store/rpg7i2km6wbil39gskh5nn3pwjh92wjn-ustreamer-6.39/lib/ustreamer/janus
104     /nix/store/rpg7i2km6wbil39gskh5nn3pwjh92wjn-ustreamer-6.39/lib/ustreamer
104     /nix/store/rpg7i2km6wbil39gskh5nn3pwjh92wjn-ustreamer-6.39/lib
12      /nix/store/rpg7i2km6wbil39gskh5nn3pwjh92wjn-ustreamer-6.39/share/man/man1
12      /nix/store/rpg7i2km6wbil39gskh5nn3pwjh92wjn-ustreamer-6.39/share/man
12      /nix/store/rpg7i2km6wbil39gskh5nn3pwjh92wjn-ustreamer-6.39/share
1036    /nix/store/rpg7i2km6wbil39gskh5nn3pwjh92wjn-ustreamer-6.39

$\du /nix/store/8mvwjy9ry304smjiv8lr76a9yc3c5axq-ustreamer-6.39
920     /nix/store/8mvwjy9ry304smjiv8lr76a9yc3c5axq-ustreamer-6.39/bin
24      /nix/store/8mvwjy9ry304smjiv8lr76a9yc3c5axq-ustreamer-6.39/lib/python3.13/site-packages/ustreamer-6.39.dist-info
52      /nix/store/8mvwjy9ry304smjiv8lr76a9yc3c5axq-ustreamer-6.39/lib/python3.13/site-packages
52      /nix/store/8mvwjy9ry304smjiv8lr76a9yc3c5axq-ustreamer-6.39/lib/python3.13
104     /nix/store/8mvwjy9ry304smjiv8lr76a9yc3c5axq-ustreamer-6.39/lib/ustreamer/janus
104     /nix/store/8mvwjy9ry304smjiv8lr76a9yc3c5axq-ustreamer-6.39/lib/ustreamer
156     /nix/store/8mvwjy9ry304smjiv8lr76a9yc3c5axq-ustreamer-6.39/lib
12      /nix/store/8mvwjy9ry304smjiv8lr76a9yc3c5axq-ustreamer-6.39/share/man/man1
12      /nix/store/8mvwjy9ry304smjiv8lr76a9yc3c5axq-ustreamer-6.39/share/man
12      /nix/store/8mvwjy9ry304smjiv8lr76a9yc3c5axq-ustreamer-6.39/share
1088    /nix/store/8mvwjy9ry304smjiv8lr76a9yc3c5axq-ustreamer-6.39
```
