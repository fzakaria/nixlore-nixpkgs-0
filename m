From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darktable: 5.4.1 -> 5.6.0
Date: Mon, 29 Jun 2026 18:42:43 +0000
Message-ID: <534312.c4835834225@nixpkgs.nixlore.dev>
In-Reply-To: <534312@nixpkgs.nixlore.dev>
References: <534312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534312#issuecomment-4835834225
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ## `nixpkgs-review` result
> Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).
> 
> Command: `nixpkgs-review pr 534312` Commit: `b8ada0d7b05d90b8784b203519f3499322536cc7`
> 
> ### `x86_64-linux`
> ❌ 1 package failed to build:
> * photoview
> 
> ✅ 2 packages built:
> * darktable
> * photoprism
> 
> photoview

 Thanks for running `nixpkgs-review`.

   I checked the failing reverse dependency locally on current `upstream/master`:

   ```console
   nix build --no-link --print-out-paths -f . photoview
   ```

 This already fails on master with the same vendored `libheif/go/heif` type errors, while
 still using `darktable-5.4.1`. So the `photoview` failure appears to be pre-existing and
 unrelated to this darktable update.
