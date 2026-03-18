From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octavePackages.buildOctavePackage: fix package test behavior for XFAILs
Date: Wed, 18 Mar 2026 00:17:48 +0000
Message-ID: <500186.c4078820424@nixpkgs.nixlore.dev>
In-Reply-To: <500186@nixpkgs.nixlore.dev>
References: <500186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500186#issuecomment-4078820424
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mdaniels5757 Are there any packages whose tests have XFAILs that should be caught by us? (i.e. missing package input to test environment, etc.) that this change would now make us miss? Or are all of them because of upstream issues?
