From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: make `nodejs_*` depend on `nodejs-slim_*`
Date: Thu, 22 Jan 2026 09:42:28 +0000
Message-ID: <481461.c3783459988@nixpkgs.nixlore.dev>
In-Reply-To: <481461@nixpkgs.nixlore.dev>
References: <481461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481461#issuecomment-3783459988
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there any reason you're creating two packages rather than having one, but moving `npm` into its own output?
IIRC it's recommended to always ship the npm version that's bundled with nodejs and that way there'd be a single package to maintain (as opposed to a split out pkgs.npm), no?
