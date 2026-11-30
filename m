From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dhcpcd: enable polkit with systemd-resolved
Date: Mon, 30 Nov 2026 10:30:00 +0000
Message-ID: <569997.r6110476975@nixpkgs.nixlore.dev>
In-Reply-To: <569997@nixpkgs.nixlore.dev>
References: <569997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569997#pullrequestreview-6110476975
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think the PR works fine, but there's another issue which it should be extended to cover. You'll probably also want to rebase it on the latest master. I'd also suggest removing the release note and backporting this to `26.11` so that the module behaves properly on both unstable and the latest stable.
