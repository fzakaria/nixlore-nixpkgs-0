From: "Chaostheorie" <Chaostheorie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nebula: enable reloadable configuration
Date: Fri, 05 Sep 2025 12:21:12 +0000
Message-ID: <428961.c3258161137@nixpkgs.nixlore.dev>
In-Reply-To: <428961@nixpkgs.nixlore.dev>
References: <428961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428961#issuecomment-3258161137
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The systemd block was moved because a `let`/`in` was inserted before it. I could try to inline the `let`/`in` parts however they bloated the code itself too much imo, when colocated with `environment.etc`.
