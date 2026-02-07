From: "saadndm" <saadndm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elephant: init at 2.19.2, nixos/elephant: init service
Date: Sat, 07 Feb 2026 00:45:05 +0000
Message-ID: <483810.c3863194260@nixpkgs.nixlore.dev>
In-Reply-To: <483810@nixpkgs.nixlore.dev>
References: <483810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483810#issuecomment-3863194260
X-GitHub-Login: saadndm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, I agree, having it as a single package is better and I've applied your patch. I also added a systemd service for it at `nixos/modules/services/misc`, tested it locally and it works, also added it to release notes. If it looks good to you, I can mark this pr ready for review?
