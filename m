From: "rski" <rski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gopls: build failure on darwin systems during versionCheckPhase
Date: Wed, 24 Dec 2025 13:00:51 +0000
Message-ID: <473777.c3689736900@nixpkgs.nixlore.dev>
In-Reply-To: <473777@nixpkgs.nixlore.dev>
References: <473777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473777#issuecomment-3689736900
X-GitHub-Login: rski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like gopls starts its cache before returning the version and that fails for darwin for whatever reason. I have no experience with darwin, the only hint I can offer is that GOPLSCACHE sets the directory so maybe setting it to some other value during versionCheckHook will help
