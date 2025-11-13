From: "daylinmorgan" <daylinmorgan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Nim Programing Language
Date: Thu, 13 Nov 2025 13:00:52 +0000
Message-ID: <460877.c3527708526@nixpkgs.nixlore.dev>
In-Reply-To: <460877@nixpkgs.nixlore.dev>
References: <460877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/460877#issuecomment-3527708526
X-GitHub-Login: daylinmorgan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We should create a upstream buildNimblePackage for nimble projects and then buildNimPackage is for nim legacy stuff only.

I'd sooner just add additional arguments (`nimbleLockFile`, `nimbleLockHash`) to buildNimPackage.
