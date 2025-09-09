From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frigate: add converted OpenVINO SSDLite MobileNetV2 model
Date: Tue, 09 Sep 2025 10:38:38 +0000
Message-ID: <441384.c3270070607@nixpkgs.nixlore.dev>
In-Reply-To: <441384@nixpkgs.nixlore.dev>
References: <441384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441384#issuecomment-3270070607
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @mweinelt I've tested this change with Frigate 0.15.2 on stable, because with Frigate 0.16.0 on unstable I'm not able to login (neither on existing nor fresh installations), which is probably an issue with the nixpkgs service or package, because I don't see any issues for Frigate itself.

The unstable package also requires the unstable module and I assume that's what you missed.
