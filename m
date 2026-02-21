From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/networking: allow hostName to be an FQDN
Date: Sat, 21 Feb 2026 19:57:50 +0000
Message-ID: <465155.c3939335655@nixpkgs.nixlore.dev>
In-Reply-To: <465155@nixpkgs.nixlore.dev>
References: <465155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465155#issuecomment-3939335655
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> With just an FQDN `hostName` this isn't possible, so I think it makes sense to keep both options.

Actually now that I think of it, since `fqdn` isn't read-only anymore we could probably remove `domain` entirely and only use `fqdn` for this if we wanted. Whether or not that's a good idea is something else, but there isn't anything technically preventing this AFAICT.
