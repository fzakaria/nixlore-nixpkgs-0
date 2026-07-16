From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] treewide: fix eval on unsupported systems
Date: Thu, 16 Jul 2026 18:18:21 +0000
Message-ID: <542642.r4716526876@nixpkgs.nixlore.dev>
In-Reply-To: <542642@nixpkgs.nixlore.dev>
References: <542642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542642#pullrequestreview-4716526876
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes for `dbeaver-bin` which I maintain look good. I wanted to suggest dropping x86_64-darwin from the update script and sources, but it was already done in https://github.com/NixOS/nixpkgs/pull/541166 and https://github.com/NixOS/nixpkgs/pull/541145 (I just wasn't pinged because it was a treewide).

For other packages (e.g. `brave`) I'm not sure if it's good to default to x86_64-linux if the system is unsupported, why is it a problem if they fail to eval on a system they are not supported on?
