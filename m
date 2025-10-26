From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchgit, fetchFromGitHub: preserve attributes through overrideAttrs
Date: Sun, 26 Oct 2025 00:46:09 +0000
Message-ID: <455637.c3447902524@nixpkgs.nixlore.dev>
In-Reply-To: <455637@nixpkgs.nixlore.dev>
References: <455637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455637#issuecomment-3447902524
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @ShamrockLee – perhaps using `lib.extendMkDerivation` here would be more suitable?

Edit: whoops, Philip beat me to it.
