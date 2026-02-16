From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bilibili: build from source
Date: Mon, 16 Feb 2026 03:27:33 +0000
Message-ID: <490383.c3906244376@nixpkgs.nixlore.dev>
In-Reply-To: <490383@nixpkgs.nixlore.dev>
References: <490383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490383#issuecomment-3906244376
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

buildPhase mirrors tools/*.sh. those files usually don't change across versions so future maintenance work might not be very complex
