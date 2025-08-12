From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] treewide: remove `disabled = pythonOlder` where it's matching only removed Python
Date: Tue, 12 Aug 2025 10:41:11 +0000
Message-ID: <426616.c3178779599@nixpkgs.nixlore.dev>
In-Reply-To: <426616@nixpkgs.nixlore.dev>
References: <426616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426616#issuecomment-3178779599
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> essentially similar to `meta.broken` in that they only concern combinations of in-tree python interpreters and these packages

yes, sorta: when a disabled package is evaluated, it errors with "PACKAGE doesn't support Python PYTHONVERSION", except it's Python-specific and is thus a top-level attr instead of meta one
