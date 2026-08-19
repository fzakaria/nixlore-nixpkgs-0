From: "eiskasten" <eiskasten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/acme: Add renewal fail config option
Date: Wed, 19 Aug 2026 06:49:08 +0000
Message-ID: <553704.c5338561442@nixpkgs.nixlore.dev>
In-Reply-To: <553704@nixpkgs.nixlore.dev>
References: <553704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553704#issuecomment-5338561442
X-GitHub-Login: eiskasten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I maintain a whole infrastructure of hosts deployed and destroyed on more than a daily basis. When my step-ca is deployed (and also hosts which rely on it) dns is not in place yet, making this relevant for me to speed up processes dependent on the certs.

since it relies on systemd to configure the interval, i also do not see why it should be dependent on the client implemention.
