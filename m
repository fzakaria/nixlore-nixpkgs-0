From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] signal-desktop: fix darwin build
Date: Thu, 12 Feb 2026 07:37:20 +0000
Message-ID: <438033.c3889143232@nixpkgs.nixlore.dev>
In-Reply-To: <438033@nixpkgs.nixlore.dev>
References: <438033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438033#issuecomment-3889143232
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got `signal-desktop.ringrtc` and `signal-desktop` working! 

I made a few changes over this PR + the webrtc.patch

You can get the changes from:
https://github.com/iamanaws/nixpkgs/tree/pkgs/signal-desktop

This has been tested for basic functionality on aarch64, but polish and further testing may be required
