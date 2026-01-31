From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: (Many) Haskell packages relying on c2hs for bindings break with gcc15/C23 default
Date: Sat, 31 Jan 2026 11:57:20 +0000
Message-ID: <478368.c3828244834@nixpkgs.nixlore.dev>
In-Reply-To: <478368@nixpkgs.nixlore.dev>
References: <478368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/478368#issuecomment-3828244834
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've proposed https://github.com/visq/language-c/pull/104 which actually already fixes all of the packages listed except for `avif` (which uses `[[nodiscard]]`) here even though it doesn't add complete C23 support.

Update: This change has been included in `language-c-0.10.2`.
