From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefly-iii: 6.4.22 -> 6.5.9
Date: Thu, 05 Mar 2026 16:18:23 +0000
Message-ID: <496916.c4006226700@nixpkgs.nixlore.dev>
In-Reply-To: <496916@nixpkgs.nixlore.dev>
References: <496916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496916#issuecomment-4006226700
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually come to think of it, @diogotcorreia why not have `php ? php85` in the inputs then just use `php` everywhere instead of using `let ... in`? That way it becomes trivially overridable for everyone.
