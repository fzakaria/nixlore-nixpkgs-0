From: "RadxaYuntian" <RadxaYuntian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/technitium-dns-server: crash on service start
Date: Mon, 03 Aug 2026 03:55:01 +0000
Message-ID: <470463.c5162115289@nixpkgs.nixlore.dev>
In-Reply-To: <470463@nixpkgs.nixlore.dev>
References: <470463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/470463#issuecomment-5162115289
X-GitHub-Login: RadxaYuntian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting `systemd.technitium-dns-server.serviceConfig.WorkingDirectory` works, as mentioned in my issue body as a potential workaround.

Question is if we want to apply it to all dotnet services.
