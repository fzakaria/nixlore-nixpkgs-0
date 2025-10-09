From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] shader-slang: 2025.17.2 -> 2025.18.2
Date: Thu, 09 Oct 2025 14:27:44 +0000
Message-ID: <450298.r3319288757@nixpkgs.nixlore.dev>
In-Reply-To: <450298@nixpkgs.nixlore.dev>
References: <450298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450298#pullrequestreview-3319288757
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Amazing! I built and tested this on `aarch64-darwin` with this example:

```slang
export __extern_cpp int main()
{
    printf("Hello, world!\n");
    return 0;
}
```

For example, via `mkShell` with `hardeningDisable = [ "format" ]`:

```sh
slangc hello.slang -target executable -o hello && ./hello
```

> @samestep as you practically already are a co-maintainer of this package, do you mind if I add you officially?

Works for me!

Reviewed-by: samestep <samestep@users.noreply.github.com>
