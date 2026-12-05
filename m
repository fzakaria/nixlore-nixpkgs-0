From: "TomJohnZ" <TomJohnZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireguard: add endpointCommand option
Date: Sat, 05 Dec 2026 15:36:21 +0000
Message-ID: <559383.r6203955707@nixpkgs.nixlore.dev>
In-Reply-To: <559383@nixpkgs.nixlore.dev>
References: <559383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559383#pullrequestreview-6203955707
X-GitHub-Login: TomJohnZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a ton for adding this option! It it much cleaner than the hack I was using to implement WG namespace separation.

I've been using this PR for the past month and it's been working quite well. I just had one small suggestion to improve the reliability with respect to transient DNS failures.
