From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud{33,34,35}: use symlink to cacerts instead of vendored bundle
Date: Thu, 22 Oct 2026 08:57:01 +0000
Message-ID: <576600.c6336839673@nixpkgs.nixlore.dev>
In-Reply-To: <576600@nixpkgs.nixlore.dev>
References: <576600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576600#issuecomment-6336839673
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes as long as we set the config option in the module, removing the bundle from the output should not break anything (and if it would, then it's an upstream bug).
