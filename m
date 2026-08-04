From: "vietNGit" <vietNGit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Obsidian: Cannot build obsidian-1.13.4 on aarch64-darwin
Date: Tue, 04 Aug 2026 18:00:06 +0000
Message-ID: <549208.c5182762792@nixpkgs.nixlore.dev>
In-Reply-To: <549208@nixpkgs.nixlore.dev>
References: <549208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/549208#issuecomment-5182762792
X-GitHub-Login: vietNGit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you so much for your help @samestep , I tried pinning nixpkgs to dea0d9eeca494734e596f3f4a813324d6af41265 and it works. Will close this issue since the fix is already in the pipeline 🙏🏽 
Temp fix: `nixpkgs.url = "github:NixOS/nixpkgs/dea0d9eeca494734e596f3f4a813324d6af41265"`
