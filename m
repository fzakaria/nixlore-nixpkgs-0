From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.shader-slang.slang-language-extension: init at 2.0.1
Date: Mon, 25 Aug 2025 20:15:40 +0000
Message-ID: <436862.r3152878271@nixpkgs.nixlore.dev>
In-Reply-To: <436862@nixpkgs.nixlore.dev>
References: <436862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436862#pullrequestreview-3152878271
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Overall structure is good, but it has two problems:
1. Would create an incorrect package on non-linux non-darwin platforms silently. 
2. Lots of repeated code (in the binaries attrset) that can just be `stdenv.hostPlatform.extensions`
