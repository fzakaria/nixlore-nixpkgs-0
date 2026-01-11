From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains: switch builder to use extendMkDerivation pattern
Date: Sun, 11 Jan 2026 10:44:47 +0000
Message-ID: <478575.c3734389712@nixpkgs.nixlore.dev>
In-Reply-To: <478575@nixpkgs.nixlore.dev>
References: <478575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478575#issuecomment-3734389712
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fact that there are now more rebuilds than before really confuses me. I can't really figure out why? I guess maybe because of the default attrs and how they are merged? Or some interactions with the overrides in the IDEs? But then why is `mps` rebuild on Darwin?
