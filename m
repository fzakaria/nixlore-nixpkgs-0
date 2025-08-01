From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: Remove extra merge operator in meta
Date: Fri, 01 Aug 2025 16:01:11 +0000
Message-ID: <430132.c3145053647@nixpkgs.nixlore.dev>
In-Reply-To: <430132@nixpkgs.nixlore.dev>
References: <430132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430132#issuecomment-3145053647
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've decided to remove all merges that don't involve user input, and filter resulting attributes in one `removeAttrs` call. It seems to save even more time and memory.
