From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: Add wantedBy with multi-user.target for acme-order-renew-* services
Date: Wed, 22 Oct 2025 12:27:24 +0000
Message-ID: <454526.r3365552024@nixpkgs.nixlore.dev>
In-Reply-To: <454526@nixpkgs.nixlore.dev>
References: <454526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454526#pullrequestreview-3365552024
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'm quite sure this breaks the change we made, as this would lead to the acme-order-renew units being started on _every_ system boot (or maybe even switch). I'll need to check though, but I block this until I have done.
