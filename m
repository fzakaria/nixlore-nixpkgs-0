From: "cedric-lamalle" <cedric-lamalle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ruby3.3-mathematical
Date: Mon, 13 Oct 2025 11:13:28 +0000
Message-ID: <451485.c3397061499@nixpkgs.nixlore.dev>
In-Reply-To: <451485@nixpkgs.nixlore.dev>
References: <451485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/451485#issuecomment-3397061499
X-GitHub-Login: cedric-lamalle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
➜ git show
commit 099f05dff0a166277a540a3f8684fd2e94d47245 (HEAD -> master, origin/master, origin/HEAD)
Merge: 2bab612c2fb6 5a3404c6ded1
Author: Weijia Wang <9713184+wegank@users.noreply.github.com>
Date:   Mon Oct 13 10:49:15 2025 +0000

    igv: 2.17.4 -> 2.19.6 (#446252)
```
Here is the result of the build (it was super quick!):
```console
➜ nix-build -A asciidoctor
warning: Nix search path entry '/home/cedric/.nix-defexpr/channels' does not exist, ignoring
these 2 derivations will be built:
  /nix/store/0mp6cxz5wzrnfz1725ss0w8ajygqfjxa-asciidoctor-2.0.23.drv
  /nix/store/5kr1pa5zgp9ja7pxdrjp339pxgz9n8pk-asciidoctor-2.0.23.drv
these 2 paths will be fetched (0.02 MiB download, 0.09 MiB unpacked):
  /nix/store/5g0jmvfrrbz9l5xdinanzn0bpxxjgkkb-gemfile-and-lockfile
  /nix/store/gdq17ba6lhzb2kz8ln65xzlsrh6srp7d-ruby3.3-tilt-2.4.0
copying path '/nix/store/5g0jmvfrrbz9l5xdinanzn0bpxxjgkkb-gemfile-and-lockfile' from 'https://cache.nixos.org'...
copying path '/nix/store/gdq17ba6lhzb2kz8ln65xzlsrh6srp7d-ruby3.3-tilt-2.4.0' from 'https://cache.nixos.org'...
building '/nix/store/0mp6cxz5wzrnfz1725ss0w8ajygqfjxa-asciidoctor-2.0.23.drv'...
created 67 symlinks in user environment
building '/nix/store/5kr1pa5zgp9ja7pxdrjp339pxgz9n8pk-asciidoctor-2.0.23.drv'...
/nix/store/vl1yj7hm310an0ljsgbxvm364d6ks2yx-asciidoctor-2.0.23/lib/ruby/gems/3.3.0/gems/asciidoctor-2.0.23/man/asciidoctor.1
/nix/store/k5lv5cvdv9r4rk0rxdbhzy0iwh3wj4v1-asciidoctor-2.0.23
```
