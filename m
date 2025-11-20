From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] knot-resolver{,-manager}_6: init at 6.0.16 and nixos/knot-resolver: init
Date: Thu, 20 Nov 2025 15:02:09 +0000
Message-ID: <463467.c3558523919@nixpkgs.nixlore.dev>
In-Reply-To: <463467@nixpkgs.nixlore.dev>
References: <463467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463467#issuecomment-3558523919
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Though there's a caveat that some (unusual) changes aren't allowed to do by a reload, and you need to restart the service in that case.  (location of management API, garbage collector config, graphite bridge)
