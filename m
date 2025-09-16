From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/murmur: Hard-code log directory to /var/log/murmur
Date: Tue, 16 Sep 2025 20:31:15 +0000
Message-ID: <442806.r3231601887@nixpkgs.nixlore.dev>
In-Reply-To: <442806@nixpkgs.nixlore.dev>
References: <442806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442806#pullrequestreview-3231601887
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

looks reasonable enough. But strictly speaking, you could use `ReadWritePaths` explicitly to make the log dir accessible in the context of `ProtectSystem="strict"` (likely a worse option...)

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
