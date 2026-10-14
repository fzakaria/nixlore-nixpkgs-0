From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Vendored copies of system libraries in Rust crates
Date: Wed, 14 Oct 2026 21:19:45 +0000
Message-ID: <570943.c6178744974@nixpkgs.nixlore.dev>
In-Reply-To: <570943@nixpkgs.nixlore.dev>
References: <570943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570943#issuecomment-6178744974
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: After these issues were created I added more forcing variables for jemalloc and libssh2. jemalloc is the weird one out as it is fixed with
```nix
{
  # ...
  buildInputs = [ rust-jemalloc-sys ];
  # ...
}
```
