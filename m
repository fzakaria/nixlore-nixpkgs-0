From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/virtualisation: Add support for passing credentials
Date: Fri, 22 Aug 2025 15:27:09 +0000
Message-ID: <435886.c3214775380@nixpkgs.nixlore.dev>
In-Reply-To: <435886@nixpkgs.nixlore.dev>
References: <435886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435886#issuecomment-3214775380
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can still avoid copying to the nix store of the VM if you use the `.source` option and point it to a path on the host.   The `.text` option I want to keep as it's convenient for passing in non-sensitive credentials. And the easiest way to implement `.text` was through setting `.source` to a nix store path file for me
