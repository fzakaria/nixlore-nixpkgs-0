From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: 1.104.7 -> 1.106.3
Date: Thu, 03 Dec 2026 17:03:45 +0000
Message-ID: <596873.c7385898391@nixpkgs.nixlore.dev>
In-Reply-To: <596873@nixpkgs.nixlore.dev>
References: <596873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596873#issuecomment-7385898391
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`go-ipn` failure seems to probably be flaky under load(ran it again alone and it passed), and the `go-tsnet` failure is an upstream test issue that was fixed with https://github.com/tailscale/tailscale/pull/22635 , which wasn't in this release. Good to merge imo.
