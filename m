From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seaweedfs: 4.18 -> 4.19
Date: Sat, 11 Apr 2026 11:35:17 +0000
Message-ID: <508217.c4229351038@nixpkgs.nixlore.dev>
In-Reply-To: <508217@nixpkgs.nixlore.dev>
References: <508217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508217#issuecomment-4229351038
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, this is kinda weird. Now I get the same error in a different test. Testing it without Nix sandbox is also flaky: on the first pass I did get an error, on the second pass the error was gone (gotest cache was disabled).
