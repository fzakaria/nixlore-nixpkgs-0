From: "goertzenator" <goertzenator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] claude-desktop: init at 4.4212.0
Date: Sat, 18 Jul 2026 15:29:59 +0000
Message-ID: <537215.c5011820656@nixpkgs.nixlore.dev>
In-Reply-To: <537215@nixpkgs.nixlore.dev>
References: <537215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537215#issuecomment-5011820656
X-GitHub-Login: goertzenator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have been using this all week and it has mostly worked well, my one issue was that the version was out of date and lacked the local/cloud selector for Cowork sessions.  I know Claude Desktop updates very frequently and I think this will be troublesome for NixOS.

Years ago Discord had this same problem: it updated frequently, the self-update facility was inoperative, and the NixOS version was always behind.  At some point the self-update did get enabled and it has worked perfectly for me for a long time now.  It updates about once a week.

I think Claude Desktop is in the same boat.  It is constantly updating and strongly coupled to a constantly updating web service.  Having the latest version is more important than the benefits that Nix versioning offers.

I have no idea how Discord does it, and I do not know if this is practical for Claude Desktop.
