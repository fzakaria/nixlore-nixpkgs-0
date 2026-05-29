From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stirling-pdf: 2.8.0 -> 2.10.1
Date: Fri, 29 May 2026 18:04:38 +0000
Message-ID: <524498.c4578297083@nixpkgs.nixlore.dev>
In-Reply-To: <524498@nixpkgs.nixlore.dev>
References: <524498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524498#issuecomment-4578297083
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given that this version bump contains an urgent update that has security fixes I believe this should be backported to the stable branch that's releasing soon.

However, the darwin build is currently broken and I intend to fix it before we merge this.
Edit: the darwin build is probably fine, just have to disable the sandbox.
