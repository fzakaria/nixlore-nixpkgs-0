From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kirigami: fix unreproducible builds by disabling QML cachegen
Date: Thu, 20 Nov 2025 22:05:03 +0000
Message-ID: <463559.c3560255222@nixpkgs.nixlore.dev>
In-Reply-To: <463559@nixpkgs.nixlore.dev>
References: <463559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463559#issuecomment-3560255222
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, we should really not be doing this. The cache is valuable, especially with how many path lookups Qt already does.
