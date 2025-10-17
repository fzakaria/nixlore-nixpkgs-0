From: "charludo" <charludo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pinchflat: make TZ variable optional
Date: Fri, 17 Oct 2025 05:21:36 +0000
Message-ID: <452647.r3348343725@nixpkgs.nixlore.dev>
In-Reply-To: <452647@nixpkgs.nixlore.dev>
References: <452647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452647#pullrequestreview-3348343725
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for the fix! Have you checked #443248? We discussed this solution there, but IMO it would be slightly nicer to not set `UTC` by default, instead letting pinchflat itself take care of that. See [this comment](https://github.com/NixOS/nixpkgs/pull/443248#issuecomment-3400229663). Would you mind adapting that solution in this PR?
