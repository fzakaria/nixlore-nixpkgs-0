From: "Necoro" <Necoro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] discord: update sources (0.0.117 -> 0.0.120)
Date: Thu, 15 Jan 2026 23:02:10 +0000
Message-ID: <480399.c3757299506@nixpkgs.nixlore.dev>
In-Reply-To: <480399@nixpkgs.nixlore.dev>
References: <480399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480399#issuecomment-3757299506
X-GitHub-Login: Necoro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please do not target the `release-25.11` branch. The correct workflow is: Update master and backport to stable if necessary. This backporting is normally done by using the correct labels that then trigger bots to do the backporting.

Please make sure you have read [CONTRIBUTING.md](/CONTRIBUTING.md).
