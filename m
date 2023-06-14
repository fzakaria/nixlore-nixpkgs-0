From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Decide on a recursive attribute set tree flattening function
Date: Wed, 14 Jun 2023 16:36:18 +0000
Message-ID: <237776.c1591620225@nixpkgs.nixlore.dev>
In-Reply-To: <237776@nixpkgs.nixlore.dev>
References: <237776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237776#issuecomment-1591620225
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

maybe we can start with `concatMapAttrsWith`, something like [this](https://github.com/nix-community/haumea/blob/7b93825345b989d70374f9ad6b24d1ed75dfba9c/src/transformers/__utils/concatMapAttrsWith.nix)
