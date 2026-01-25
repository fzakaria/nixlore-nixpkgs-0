From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] hytale-launcher: init at 2026.03.03-a4f6003
Date: Sun, 25 Jan 2026 05:48:19 +0000
Message-ID: <479368.c3796034581@nixpkgs.nixlore.dev>
In-Reply-To: <479368@nixpkgs.nixlore.dev>
References: <479368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479368#issuecomment-3796034581
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could someone rebase or pull in latest master?

I have an overlay that pulls in `nixpkgs.config` from my main system to retain the unfree predicate behaviour. #481399 breaks this behaviour since there's a mismatch in `replaceStdenv`'s signature.
