From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yadmMinimal: allow overriding`yadm`'s arguments
Date: Tue, 09 Jun 2026 18:43:25 +0000
Message-ID: <529970.c4662936139@nixpkgs.nixlore.dev>
In-Reply-To: <529970@nixpkgs.nixlore.dev>
References: <529970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529970#issuecomment-4662936139
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pattern is kind of strange. My gut feeling is that one should not be overriding the `*Minimal` packages, and overriding the base packages instead. I feel like a better way would be to create a passthru helper instead if you do really want this mechanism though.
