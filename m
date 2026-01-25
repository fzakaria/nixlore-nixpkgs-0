From: "adriansalamon" <adriansalamon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coredns: 1.13.2 -> 1.14.1
Date: Sun, 25 Jan 2026 14:18:10 +0000
Message-ID: <480354.c3796730517@nixpkgs.nixlore.dev>
In-Reply-To: <480354@nixpkgs.nixlore.dev>
References: <480354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480354#issuecomment-3796730517
X-GitHub-Login: adriansalamon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to break builds using `externalPlugins`, at least for me. I think we also need to do a `go mod vendor` after running `go generate` inside the `modBuildPhase` in order to also vendor external plugins, but I am not a Go expert.
