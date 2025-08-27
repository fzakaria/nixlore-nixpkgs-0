From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: Add sysupdated flag
Date: Wed, 27 Aug 2025 18:05:57 +0000
Message-ID: <437589.c3229216475@nixpkgs.nixlore.dev>
In-Reply-To: <437589@nixpkgs.nixlore.dev>
References: <437589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437589#issuecomment-3229216475
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fair enough, and than you for spotting this one :+1:
There was a subtle difference here, notably switching `sysupdated` independent from `sysupdate`, but that small change of semantics is likely negligible and we can just toggle them together.
