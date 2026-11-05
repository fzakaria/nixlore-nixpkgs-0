From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aurral: 2.12.0 -> 2.13.0
Date: Thu, 05 Nov 2026 23:14:43 +0000
Message-ID: <583128.r5793490465@nixpkgs.nixlore.dev>
In-Reply-To: <583128@nixpkgs.nixlore.dev>
References: <583128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583128#pullrequestreview-5793490465
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This version adds /restore endpoint that terminates the server with SIGTERM. Our systemd unit is Restart=on-failure, so it won't come back after restore. We should change it to =always.
