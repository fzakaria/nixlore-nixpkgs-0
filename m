From: "kraftnix" <kraftnix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] grimmory,nixos/grimmory: init at 3.5.0, init module
Date: Sat, 10 Oct 2026 00:43:40 +0000
Message-ID: <549682.c6091761469@nixpkgs.nixlore.dev>
In-Reply-To: <549682@nixpkgs.nixlore.dev>
References: <549682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549682#issuecomment-6091761469
X-GitHub-Login: kraftnix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd probably ask upstream to bump their jacoco dep at a minimum. Not sure what the effort of gradle upgrade is, but a patch release on a dep seems pretty low effort to update.

I checked, and trying to build with gradle 9.7.1 and jacoco 0.8.15 is not possible, likewise gradle 9.8.0 and jacoco 0.8.14. So we would need for upstream to update their gradle version to 9.8.0.

> The patch here is small enough to not be much of a bother to carry though.

I would be inclined to also carry through for now, if the patch ever needed to be larger I would definitely want to push upstream, but due to the above incompatibility depending on gradle version, I believe this is acceptable for this version of grimmory.
