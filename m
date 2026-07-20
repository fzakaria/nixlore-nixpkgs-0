From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] frame-media-converter: init at 0.31.1
Date: Mon, 20 Jul 2026 07:42:33 +0000
Message-ID: <541119.c5019885918@nixpkgs.nixlore.dev>
In-Reply-To: <541119@nixpkgs.nixlore.dev>
References: <541119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541119#issuecomment-5019885918
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am unable to run it on my nixos : 
```log
/nix/store/pmf6wj1d3mfysv168vrxv37ynvm0bsaf-frame-media-converter-0.31.0/bin/frame 

thread 'main' (1412720) panicked at vendor/gpui-ce/crates/gpui_linux/src/linux/wayland/client.rs:536:49:
called `Result::unwrap()` on an `Err` value: NoWaylandLib
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
[1]    1412720 abort (core dumped)  
```
