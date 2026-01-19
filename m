From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/resolved: resurrect extraConfig as a deprecated option
Date: Mon, 19 Jan 2026 02:02:37 +0000
Message-ID: <481484.c3766078723@nixpkgs.nixlore.dev>
In-Reply-To: <481484@nixpkgs.nixlore.dev>
References: <481484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481484#issuecomment-3766078723
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How did you come up with that configuration? :eyes: 

I don't think ordering within the configuration matters. DNS= is supposed to be a space-separated list, not multiple keys. It might work by accident, but it is not documented that way.
