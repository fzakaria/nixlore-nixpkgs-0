From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] patch-shebangs: optimize bash and add ANSI C implementation
Date: Mon, 02 Feb 2026 12:39:50 +0000
Message-ID: <482713.c3834888523@nixpkgs.nixlore.dev>
In-Reply-To: <482713@nixpkgs.nixlore.dev>
References: <482713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482713#issuecomment-3834888523
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```diff
> +def main() -> None:
> +    args = sys.argv[1:]
> ```

Why not use `argparse`? Speaking of another implementation, I think Python is too far in the bootstrap chain to be used for that. Today with LLMs etc you can write an ANSI C program that would do that much faster, and would not require an interpreter.
