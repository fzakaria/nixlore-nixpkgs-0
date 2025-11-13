From: "shelvacu" <shelvacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jellyfin: add hardware transcode options to module
Date: Thu, 13 Nov 2025 19:18:28 +0000
Message-ID: <457987.c3529336799@nixpkgs.nixlore.dev>
In-Reply-To: <457987@nixpkgs.nixlore.dev>
References: <457987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457987#issuecomment-3529336799
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Upgrading to this could possibly break the options already set in the dashboard as they would be overridden, so maybe this is considered a breaking change?

As currently written this is not a breaking change; `encoding.xml` only gets replaced if `hardwareAcceleration.enable` is true, and its false by default, so updating to this config should be fine.
