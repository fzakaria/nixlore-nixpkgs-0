From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests.writers.makeScriptWriter: init
Date: Thu, 12 Nov 2026 11:00:14 +0000
Message-ID: <586554.c6821762783@nixpkgs.nixlore.dev>
In-Reply-To: <586554@nixpkgs.nixlore.dev>
References: <586554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586554#issuecomment-6821762783
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! Maybe we could also have a test for the case that `content` is a path? Unless we want to deprecate that functionality (which I'd prefer eventually). And similarly, test something in `check` that involves `$contentPath`?
