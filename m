From: "JuliusFreudenberger" <JuliusFreudenberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teleport: fix rdpclient linking with Go 1.26.11
Date: Mon, 16 Nov 2026 19:55:01 +0000
Message-ID: <588350.c6927468003@nixpkgs.nixlore.dev>
In-Reply-To: <588350@nixpkgs.nixlore.dev>
References: <588350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588350#issuecomment-6927468003
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Teleport v18.11.10 is built with Go v1.26.10

Thank you for the insight! We do not have a choice which patch version of Go compiler is used within nixpkgs.
If there is something to learn from an upcoming release, we can have a look how we can use that.

Speaking of release source: Do you know if upcoming releases will be released as source code as well? We have been waiting for source releases for some weeks now
