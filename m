From: "abkein" <abkein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/regreet: set greeter user home to a writable state dir
Date: Tue, 10 Nov 2026 20:25:12 +0000
Message-ID: <531211.c6778388178@nixpkgs.nixlore.dev>
In-Reply-To: <531211@nixpkgs.nixlore.dev>
References: <531211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531211#issuecomment-6778388178
X-GitHub-Login: abkein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @fufexan, would you be willing to review this PR when you have a chance?

It fixes GTK shader-cache warnings caused by ReGreet's default greeter home being `/var/empty`, by setting it to the existing writable state directory.

The PR has been open since June without review. I've tested the change locally and included the `nixpkgs-review` results.

Thanks!
