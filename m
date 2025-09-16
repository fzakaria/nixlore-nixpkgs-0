From: "polyfloyd" <polyfloyd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: lief
Date: Tue, 16 Sep 2025 14:12:32 +0000
Message-ID: <443121.c3298964240@nixpkgs.nixlore.dev>
In-Reply-To: <443121@nixpkgs.nixlore.dev>
References: <443121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/443121#issuecomment-3298964240
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Python module seems to be feature gated behind a cmake flag that is off by default. Going to have a whack at it, should be an easy fix
