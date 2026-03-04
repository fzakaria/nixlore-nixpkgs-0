From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Modular services tracking
Date: Wed, 04 Mar 2026 01:42:12 +0000
Message-ID: <428084.c3994700983@nixpkgs.nixlore.dev>
In-Reply-To: <428084@nixpkgs.nixlore.dev>
References: <428084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428084#issuecomment-3994700983
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Some relevant wisdom from the past: Eelco makes similar points about portability between service managers in https://github.com/NixOS/nixpkgs/issues/26067#issuecomment-303771655, and https://github.com/NixOS/nixpkgs/issues/26067#issuecomment-303847103 discusses the kind of thing it’d take to make a meaningful true abstraction layer here, based on Kubernetes, which is much closer to a Nix-style “you get nothing by default and everything you need from the system must be explicitly specified” model, and which would not be very compatible with the current scheme where you can assume your argv gets passed through to a fairly “bare, exposed” systemd service by default.)
