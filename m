From: "dinckelman" <dinckelman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] finetune: init at 1.9.0
Date: Fri, 28 Aug 2026 14:30:18 +0000
Message-ID: <556056.c5453771338@nixpkgs.nixlore.dev>
In-Reply-To: <556056@nixpkgs.nixlore.dev>
References: <556056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556056#issuecomment-5453771338
X-GitHub-Login: dinckelman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we compile this from source?

I've attempted to earlier today. `xcbuildHook` segfaults, seemingly because of SwiftPM dependencies, and after a quick chat with someone showing a near-identical issue, I'm unsure if it's fixable at the moment. I'll be happy to send out another pr when possible
