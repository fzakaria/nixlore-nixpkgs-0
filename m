From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/audit: fix journald test
Date: Sat, 09 Aug 2025 12:18:02 +0000
Message-ID: <432238.c3170668191@nixpkgs.nixlore.dev>
In-Reply-To: <432238@nixpkgs.nixlore.dev>
References: <432238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432238#issuecomment-3170668191
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Should the `auditd` module enable the `audit` module? The userspace daemon would be mighty pointless if the system audit isn't enabled.~~
Nvm, it already does, sorry!
