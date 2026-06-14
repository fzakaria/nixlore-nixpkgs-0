From: "vereym" <vereym@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mypaint: Error on startup (unstable)
Date: Sun, 14 Jun 2026 17:27:11 +0000
Message-ID: <447234.c4702499756@nixpkgs.nixlore.dev>
In-Reply-To: <447234@nixpkgs.nixlore.dev>
References: <447234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447234#issuecomment-4702499756
X-GitHub-Login: vereym
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for me the error seems to have changed to
```py
Traceback (most recent call last):
  File "/nix/store/kmwwa797mpnfsx1d8zi41xpfwfbyv4w6-mypaint-2.0.1/bin/..mypaint-wrapped-wrapped", line 310, in <module>
    main.main(
    ~~~~~~~~~^
        datapath,
        ^^^^^^^^^
    ...<4 lines>...
        debug=debug,
        ^^^^^^^^^^^^
    )
    ^
  File "/nix/store/kmwwa797mpnfsx1d8zi41xpfwfbyv4w6-mypaint-2.0.1/lib/mypaint/gui/main.py", line 133, in main
    lib.glib.init_user_dir_caches()
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/kmwwa797mpnfsx1d8zi41xpfwfbyv4w6-mypaint-2.0.1/lib/mypaint/lib/glib.py", line 193, in init_user_dir_caches
    k.value_name,
    ^^^^^^^^^^^^
AttributeError: 'UserDirectory' object has no attribute 'value_name'
```
