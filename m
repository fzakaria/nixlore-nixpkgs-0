From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC] Hash overriding of fetcher-constructed FODs?
Date: Sat, 08 Nov 2025 08:31:49 +0000
Message-ID: <459651.c3506150399@nixpkgs.nixlore.dev>
In-Reply-To: <459651@nixpkgs.nixlore.dev>
References: <459651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459651#issuecomment-3506150399
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fetchers aren't defined with `lib.extendMkDerivation` so I don't know what should be done there 🤔.

They will be. I'm pushing the restructuring.
`feturl`, `fetchzip`, `fetchgit`, and `fetchhg` are already defined with `lib.extendMkDerivation`.
