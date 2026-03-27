From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailutils: revert use of nss_wrapper for tests
Date: Fri, 27 Mar 2026 16:03:20 +0000
Message-ID: <503376.c4143632331@nixpkgs.nixlore.dev>
In-Reply-To: <503376@nixpkgs.nixlore.dev>
References: <503376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503376#issuecomment-4143632331
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to use a version of Nix that doesn't have the bug. 2.33 and earlier should be fine, as should 2.34.4.
