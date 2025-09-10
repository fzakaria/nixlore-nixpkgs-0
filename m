From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: enable support for user namespaces
Date: Wed, 10 Sep 2025 13:10:04 +0000
Message-ID: <440973.c3274916555@nixpkgs.nixlore.dev>
In-Reply-To: <440973@nixpkgs.nixlore.dev>
References: <440973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440973#issuecomment-3274916555
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You have to add `su` to the function attribute set (line 34 - 42)

Also, commit and PR title should be `k3s: enable support for user namespaces`
