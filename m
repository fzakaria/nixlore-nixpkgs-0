From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing configuration profile option for FRR
Date: Mon, 21 Jul 2025 10:21:38 +0000
Message-ID: <426912.c3096067541@nixpkgs.nixlore.dev>
In-Reply-To: <426912@nixpkgs.nixlore.dev>
References: <426912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426912#issuecomment-3096067541
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just had a look and now I remember, frrinit/frrcommon process the `frr_profile` and `frr_global_options` lines in `/etc/frr/daemons`. Appending lines from `daemonsExtraConfig` to `/etc/frr/daemons` seems to be an easy and flexible solution to all recent and upcoming problems 😃
