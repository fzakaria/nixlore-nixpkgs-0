From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] macvim: 181 -> 182
Date: Tue, 28 Oct 2025 07:10:03 +0000
Message-ID: <455760.c3454929682@nixpkgs.nixlore.dev>
In-Reply-To: <455760@nixpkgs.nixlore.dev>
References: <455760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455760#issuecomment-3454929682
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It occurs to me that something I forgot to check is if MacVim does SDK version testing in order to use newer APIs when building with newer SDKs.

I do wonder why we default the SDK to an older one, instead of using the newest SDK and just setting `MACOSX_DEPLOYMENT_TARGET`?
