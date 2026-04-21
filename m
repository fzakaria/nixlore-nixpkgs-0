From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/terminfo: Fix less in systemd stage 1
Date: Tue, 21 Apr 2026 16:47:42 +0000
Message-ID: <511313.c4290291928@nixpkgs.nixlore.dev>
In-Reply-To: <511313@nixpkgs.nixlore.dev>
References: <511313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511313#issuecomment-4290291928
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to get this right: this would only really be useful for tests where these commands might be invoked via the test driver, right? If yes, maybe we shouldn't enable this globally but just for tests.
