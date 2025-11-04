From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice: hide rhino behind withJava option
Date: Tue, 04 Nov 2025 15:57:09 +0000
Message-ID: <457932.c3486737153@nixpkgs.nixlore.dev>
In-Reply-To: <457932@nixpkgs.nixlore.dev>
References: <457932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457932#issuecomment-3486737153
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the feedback, it's good to know tweaking the `sourceProvenance` is something that would be accepted if I can prove it :)

I'd prefer to do that separately from this PR though - this already removes the issue of eval'ing the Java stuff.
