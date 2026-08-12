From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/getty: remove dash from closure if autologinOnce is disabled
Date: Wed, 12 Aug 2026 10:05:10 +0000
Message-ID: <550137.c5265257527@nixpkgs.nixlore.dev>
In-Reply-To: <550137@nixpkgs.nixlore.dev>
References: <550137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550137#issuecomment-5265257527
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay nevermind, that expansion does work, i just checked:
https://github.com/user-attachments/assets/5be19b90-685d-461d-b5ac-d355d9edc2de

I got slightly spooked while trying to switch to `buildShellApplication` and it complained about quoting, then got worried, but looks like this is actually fine. Will do `buildShellApplication`.
