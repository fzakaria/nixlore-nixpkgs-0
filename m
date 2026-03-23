From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnet-sdk: add withWorkloads support
Date: Mon, 23 Mar 2026 22:58:00 +0000
Message-ID: <498033.c4114245914@nixpkgs.nixlore.dev>
In-Reply-To: <498033@nixpkgs.nixlore.dev>
References: <498033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498033#issuecomment-4114245914
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@anpin What's the error you're seeing? Most workloads will need the corresponding native tooling available too i.e ios/macos/maccatalyst need xcode installed

EDIT: You might also be running into this issue https://github.com/NixOS/nixpkgs/issues/464575
