From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix `rec-set-dynamic-attrs`
Date: Tue, 13 Jan 2026 15:42:53 +0000
Message-ID: <479126.c3745048099@nixpkgs.nixlore.dev>
In-Reply-To: <479126@nixpkgs.nixlore.dev>
References: <479126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479126#issuecomment-3745048099
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there any sort of plan to check/enforce this in nixpkgs?  I just came across a case where I wanted to locally change an attribute to dynamic, and it occurred to me that it would be frustrating if I had to refactor a `rec`.

This might not be the place to discuss it, but none of the linked issues seem right.
