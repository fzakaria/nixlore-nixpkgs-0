From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writers.writeDash: check using dash -n
Date: Sat, 03 Oct 2026 07:32:28 +0000
Message-ID: <569694.c5966797981@nixpkgs.nixlore.dev>
In-Reply-To: <569694@nixpkgs.nixlore.dev>
References: <569694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569694#issuecomment-5966797981
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
$ nix-build . -A tests.writers.bin.dash --no-out-link
/nix/store/g13nw09zg7dy2afi534cxjgq2nrbn4x6-run-test-writers-dash-bin
```
