From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/navidrome: Add administration wrapper
Date: Tue, 15 Sep 2026 19:59:32 +0000
Message-ID: <543621.c5687277894@nixpkgs.nixlore.dev>
In-Reply-To: <543621@nixpkgs.nixlore.dev>
References: <543621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543621#issuecomment-5687277894
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based upon other wrappers, I switched to use systemd-run so that polkit will request the user for permissions, and also it will apply the environment file.
