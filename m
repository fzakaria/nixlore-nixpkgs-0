From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/fuse: disable by default
Date: Sat, 06 Jun 2026 07:36:41 +0000
Message-ID: <528369.c4637841562@nixpkgs.nixlore.dev>
In-Reply-To: <528369@nixpkgs.nixlore.dev>
References: <528369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528369#issuecomment-4637841562
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually yeah, those could hit the kio-fuse code path, so it should probably just be default-on for Plasma overall.
