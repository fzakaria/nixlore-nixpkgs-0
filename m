From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] verus-bin: init at version 0.2025.08.23.bb6fd4e
Date: Fri, 17 Oct 2025 01:27:39 +0000
Message-ID: <452386.r3347653278@nixpkgs.nixlore.dev>
In-Reply-To: <452386@nixpkgs.nixlore.dev>
References: <452386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452386#pullrequestreview-3347653278
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Other than that, tested and works for me.

Following the [build instructions](https://github.com/verus-lang/verus/blob/main/BUILD.md#running-the-verifier)  and running `rustup toolchain install` then [`verus ./examples/vectors.rs`](https://github.com/verus-lang/verus/blob/main/examples/vectors.rs) in the upstream repository,

```
verification results:: 9 verified, 0 errors
```

(For transparency, I had a part in writing this PR.)

Reviewed-by: stephen-huan <stephen-huan@users.noreply.github.com>
