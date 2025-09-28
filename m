From: "atagen" <atagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nvidia: broken suspend with powerManagement
Date: Sun, 28 Sep 2025 04:26:53 +0000
Message-ID: <446671.c3342267733@nixpkgs.nixlore.dev>
In-Reply-To: <446671@nixpkgs.nixlore.dev>
References: <446671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/446671#issuecomment-3342267733
X-GitHub-Login: atagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ah, just realised that boot.kernelPackages is pointing to an out of tree kernel, seems like they broke it. apologies for the spam
