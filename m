From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: add ECH options and config gen support
Date: Sun, 18 Oct 2026 20:49:22 +0000
Message-ID: <573085.r5564819267@nixpkgs.nixlore.dev>
In-Reply-To: <573085@nixpkgs.nixlore.dev>
References: <573085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573085#pullrequestreview-5564819267
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure I see the value in the auto-rollout if you need to SSH into the machine to derive the DNS record's value by hand afterwards. @leona-ya wdyt?

For me this would have the benefit that we don't need any more options for this (and people just can implement it themselves in `httpConfig = ...`).
