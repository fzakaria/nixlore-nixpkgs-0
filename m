From: "lveneris" <lveneris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] helium: init at 0.20.3
Date: Tue, 10 Mar 2026 17:34:09 +0000
Message-ID: <498572.c4033234840@nixpkgs.nixlore.dev>
In-Reply-To: <498572@nixpkgs.nixlore.dev>
References: <498572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498572#issuecomment-4033234840
X-GitHub-Login: lveneris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This currently fails to build at the patch application stage, presumably because helium has now overshot the chromium version used in nixpkgs. Rather than upgrading it here, or pinning helium to a different commit, I will wait for nixpkgs to catch up.
