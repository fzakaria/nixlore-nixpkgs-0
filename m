From: "Aurelian-Shuttleworth" <Aurelian-Shuttleworth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: swift on darwin
Date: Mon, 26 Jan 2026 14:45:33 +0000
Message-ID: <483584.c3799966368@nixpkgs.nixlore.dev>
In-Reply-To: <483584@nixpkgs.nixlore.dev>
References: <483584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483584#issuecomment-3799966368
X-GitHub-Login: Aurelian-Shuttleworth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have reported this upstream to the Swift project: https://github.com/swiftlang/swift/issues/86789. It appears to be a strictness regression in newer Clang versions affecting the 5.10.x codebase.
