From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/k3s: Expose systemd service settings in module
Date: Tue, 09 Sep 2025 22:06:01 +0000
Message-ID: <436224.c3272427843@nixpkgs.nixlore.dev>
In-Reply-To: <436224@nixpkgs.nixlore.dev>
References: <436224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436224#issuecomment-3272427843
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just realized I had also set `LimitNOFILE` here in `systemd.services.k3s.serviceConfig.LimitNOFILE`.
