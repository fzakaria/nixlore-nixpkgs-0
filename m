From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/home-assistant: complete components that need binaries in PATH
Date: Sat, 09 May 2026 14:28:20 +0000
Message-ID: <517718.c4412747638@nixpkgs.nixlore.dev>
In-Reply-To: <517718@nixpkgs.nixlore.dev>
References: <517718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517718#issuecomment-4412747638
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Will mangle the commits a bit and pick them into https://github.com/NixOS/nixpkgs/pull/518219.  The go2rtc change is required to fix the nixos test for some reason. I think the home-assistant test can break on faster machines if it gets to execute more components.
