From: "untio11" <untio11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pulumi: 3.192.0 -> 3.234.0
Date: Wed, 01 Jul 2026 17:08:39 +0000
Message-ID: <516851.c4858130034@nixpkgs.nixlore.dev>
In-Reply-To: <516851@nixpkgs.nixlore.dev>
References: <516851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516851#issuecomment-4858130034
X-GitHub-Login: untio11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Awesome! I included your commits in #536699
- [Adding you to the maintainer list](https://github.com/NixOS/nixpkgs/pull/536699/changes/46714b0550580902eb85e41abac4b4be8edb25d7)
- [Adding `pulumiPackages.pulumi-bun`](https://github.com/NixOS/nixpkgs/pull/536699/changes/fabe4a9ad0e26295f32a42a99a79ac0784d29b73). This one is slightly modified from your original commit: it also includes your additions to the `passthru` property of the main pulumi `package.nix`.

Github marks the commits as unverified because you're the author of the commit and have vigilant mode enabled, and I can't sign them. I don't think there's anything I can do about that, but it shouldn't be a real problem.

With that, #536699 subsumes this PR.
