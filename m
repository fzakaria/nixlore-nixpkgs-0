From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: 261 -> 261.1
Date: Wed, 15 Jul 2026 05:16:38 +0000
Message-ID: <540623.c4977107571@nixpkgs.nixlore.dev>
In-Reply-To: <540623@nixpkgs.nixlore.dev>
References: <540623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540623#issuecomment-4977107571
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like the faulty logic did exist in the 261 version, but the issue was about preserving the length of the version number, which 222 happens to do with 261 but not 261.1
