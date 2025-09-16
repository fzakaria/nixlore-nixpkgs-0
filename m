From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: aws-c-common
Date: Tue, 16 Sep 2025 07:33:20 +0000
Message-ID: <443233.c3296253739@nixpkgs.nixlore.dev>
In-Reply-To: <443233@nixpkgs.nixlore.dev>
References: <443233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/443233#issuecomment-3296253739
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't reproduce on 256GB RAM. but given the test name I definitely feel like the maximum amount of memory available is leaking into the build as an "impurity"
