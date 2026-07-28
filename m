From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/resolved: apply transformations to keys within resolved section
Date: Tue, 28 Jul 2026 11:49:33 +0000
Message-ID: <535649.c5103751505@nixpkgs.nixlore.dev>
In-Reply-To: <535649@nixpkgs.nixlore.dev>
References: <535649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535649#issuecomment-5103751505
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would an empty removal (`DNS=~`, `Domains=~`) maybe work? Not sure, didn't test, i am just interpolating from other systemd configs here.
