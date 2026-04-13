From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rectangle: build from source
Date: Mon, 13 Apr 2026 11:30:20 +0000
Message-ID: <509331.c4236033969@nixpkgs.nixlore.dev>
In-Reply-To: <509331@nixpkgs.nixlore.dev>
References: <509331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509331#issuecomment-4236033969
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FlameFlag it looks like these projects take quite a bit of manual build/install code that may need adjustment in version updates. Have you looked at the option of using swift-build as xcodebuild and using the upstream project files? It's been something I wanted to check and it may avoid lots of custom boilerplate.
