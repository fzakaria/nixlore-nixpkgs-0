From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.clr: introduce SimpleOpenCLSamples based impureTests
Date: Tue, 04 Nov 2025 19:12:44 +0000
Message-ID: <455559.c3487643069@nixpkgs.nixlore.dev>
In-Reply-To: <455559@nixpkgs.nixlore.dev>
References: <455559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455559#issuecomment-3487643069
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure whether to roll with this. #458517 might make this redundant, but simpleopenclsamples is way faster to run a quick set of tests with than the full conformance suite so it might still be nice for bisecting issues.
