From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ustreamer: make available as python package
Date: Sat, 01 Aug 2026 08:01:13 +0000
Message-ID: <521619.c5150526353@nixpkgs.nixlore.dev>
In-Reply-To: <521619@nixpkgs.nixlore.dev>
References: <521619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521619#issuecomment-5150526353
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tests perhaps?

This would actually be nice. This package has been automatically updated for years now and there was not much that could go wrong.
Now it's a normal package and a python package, and if they change anything on the build system that leads to the normal package and python package not working well together, we would want to automatically know that via the passthru tests.
