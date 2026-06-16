From: "EpicEric" <EpicEric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rbw: wrap with pinentry-curses for runtime PATH
Date: Tue, 16 Jun 2026 15:31:01 +0000
Message-ID: <525809.c4720487259@nixpkgs.nixlore.dev>
In-Reply-To: <525809@nixpkgs.nixlore.dev>
References: <525809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525809#issuecomment-4720487259
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

HM should work fine regardless as you said, I just don't think the hard dependency on a specific pinentry package is the way to go. My preference is for keeping rbw as it currently stands over adding an override.
