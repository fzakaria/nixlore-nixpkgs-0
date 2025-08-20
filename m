From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] systemd: remove bash
Date: Wed, 20 Aug 2025 18:13:10 +0000
Message-ID: <429972.c3207539925@nixpkgs.nixlore.dev>
In-Reply-To: <429972@nixpkgs.nixlore.dev>
References: <429972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429972#issuecomment-3207539925
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `libaio` is a valid reference in propagated build inputs though. We can't just outright delete propagation, or else consumers of `lvm2` will break.

Right…
