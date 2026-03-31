From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscodium: `vscodium.vscodeVersion` should be set to 1.112.0, not 1.112.01907
Date: Tue, 31 Mar 2026 00:25:53 +0000
Message-ID: <505096.c4158985779@nixpkgs.nixlore.dev>
In-Reply-To: <505096@nixpkgs.nixlore.dev>
References: <505096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505096#issuecomment-4158985779
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if we can just use `lib.versions.majorMinor vscodium.version` or `"${lib.versions.majorMinor vscodium.version}.0"`, given vscode switched to weekly releases...
