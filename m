From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefly-iii: 6.4.22 -> 6.5.9
Date: Thu, 26 Mar 2026 23:36:20 +0000
Message-ID: <496916.c4139016463@nixpkgs.nixlore.dev>
In-Reply-To: <496916@nixpkgs.nixlore.dev>
References: <496916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496916#issuecomment-4139016463
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@savyajha I've been thinking about it and I agree with @SuperSandro2000 and my initial proposal of using `let` `in`. By adding `php'` we're declaring an unnecessary interface that can maybe go away at some point. People can still override `php85` if needed, we don't gain much by adding `php'`.
