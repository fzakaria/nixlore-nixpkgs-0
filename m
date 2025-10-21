From: "sh4k095" <sh4k095@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.ovito: init at 3.14.1
Date: Tue, 21 Oct 2025 16:50:08 +0000
Message-ID: <452864.c3427696844@nixpkgs.nixlore.dev>
In-Reply-To: <452864@nixpkgs.nixlore.dev>
References: <452864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452864#issuecomment-3427696844
X-GitHub-Login: sh4k095
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That would be `pkgs.ovito`, this one is `pkgs.python313Packages.ovito`. The python package is essentially a scripting interface for `pkgs.ovito`, but the two can exist independently. :smiley:

I am not sure renaming the package is a good idea.
