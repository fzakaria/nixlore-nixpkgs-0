From: "huaxel" <huaxel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: trufflehog: wrapper rejects callers that pass --no-update
Date: Mon, 07 Dec 2026 22:16:29 +0000
Message-ID: <597907.c7497859699@nixpkgs.nixlore.dev>
In-Reply-To: <597907@nixpkgs.nixlore.dev>
References: <597907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/597907#issuecomment-7497859699
X-GitHub-Login: huaxel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That would unblock the Funes issue, but it would leave the Nixpkgs bug in place wouldn't it?
Any other caller that passes --no-update would still fail since the provided wrapper would add it a second time. See the issue’s reproducer, it shows the same failure with TruffleHog alone.
