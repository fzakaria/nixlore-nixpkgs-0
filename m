From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pantheon-tweaks: 2.5.2 -> 2.6.0
Date: Mon, 12 Oct 2026 23:38:22 +0000
Message-ID: <573025.c6134699825@nixpkgs.nixlore.dev>
In-Reply-To: <573025@nixpkgs.nixlore.dev>
References: <573025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573025#issuecomment-6134699825
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

appstreamcli is only used for tests, which we don't run (and if we run tests it should be put in nativeBuildInputs)
