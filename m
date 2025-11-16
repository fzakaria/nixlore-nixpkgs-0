From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pgadmin4-desktopmode
Date: Sun, 16 Nov 2025 04:23:52 +0000
Message-ID: <462063.c3537702099@nixpkgs.nixlore.dev>
In-Reply-To: <462063@nixpkgs.nixlore.dev>
References: <462063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462063#issuecomment-3537702099
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This isn't a pgadmin build failure per se but `flask-security` 
(`/nix/store/xbcj54iv1y948j6qdqn1bpbwk9cmq9zh-fish-4.2.1.drv` in the top of the log)

I've fixed that by updating `flask-security`. See https://github.com/NixOS/nixpkgs/pull/461494. 

It shouldn't take too long to trickle into Unstable
