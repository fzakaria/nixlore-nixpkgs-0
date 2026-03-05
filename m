From: "fare" <fare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: 0.17.4 -> 0.17.6
Date: Thu, 05 Mar 2026 20:51:13 +0000
Message-ID: <496844.c4007704104@nixpkgs.nixlore.dev>
In-Reply-To: <496844@nixpkgs.nixlore.dev>
References: <496844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496844#issuecomment-4007704104
X-GitHub-Login: fare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I removed my crap and restored `proxyVendor = true;` and it worked. I don't know why that failed earlier—maybe I did something else wrong. I also used the release ollama 0.17.6 for now—another PR can be used for the next version when it's released.
