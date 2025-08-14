From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-init: init at 0.1.0
Date: Thu, 14 Aug 2025 08:19:06 +0000
Message-ID: <433154.c3187439230@nixpkgs.nixlore.dev>
In-Reply-To: <433154@nixpkgs.nixlore.dev>
References: <433154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433154#issuecomment-3187439230
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I booted my laptop with this patch included and everything looks fine. One weird thing is that none of the `log::info!` calls from the switch-root service made it into the system journal. I do see a log line from the `find-etc` service though. I didn't yet figure out the difference between the two services.
