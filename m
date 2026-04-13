From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dovecot: define options for config and storage version
Date: Mon, 13 Apr 2026 21:58:22 +0000
Message-ID: <509691.c4239893570@nixpkgs.nixlore.dev>
In-Reply-To: <509691@nixpkgs.nixlore.dev>
References: <509691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509691#issuecomment-4239893570
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

imo this is something the user should set... changing any of them may require manual intervention and probably shouldn't happen automagically in the module

you could argue for setting these options based on stateVersion, but that sounds way worse (again, imo)
