From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kavita: 0.8.7 -> 0.8.8.3
Date: Sat, 15 Nov 2025 03:42:58 +0000
Message-ID: <461454.r3467594284@nixpkgs.nixlore.dev>
In-Reply-To: <461454@nixpkgs.nixlore.dev>
References: <461454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461454#pullrequestreview-3467594284
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Untested, but the diff looks good, will test later.

If the update requires changes to the module, the module changes should be included in this PR as well. Otherwise we'd be breaking unstable users for little gain since they wouldn't be able to use the updated package anyway.
