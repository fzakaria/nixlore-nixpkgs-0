From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: make ldac decoding opt-in
Date: Sun, 05 Apr 2026 17:30:47 +0000
Message-ID: <506221.c4189237312@nixpkgs.nixlore.dev>
In-Reply-To: <506221@nixpkgs.nixlore.dev>
References: <506221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506221#issuecomment-4189237312
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a known bug, should be fixed with the next staging iteration. For now `services.pipewire.package = pkgs.pipewire.override { libldac-dec = null; }` should fix it.
