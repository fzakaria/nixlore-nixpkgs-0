From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jdk{8,11,17,23,24}: always enable __structuredAttrs; cleanup
Date: Thu, 17 Jul 2025 22:46:48 +0000
Message-ID: <425773.c3085736473@nixpkgs.nixlore.dev>
In-Reply-To: <425773@nixpkgs.nixlore.dev>
References: <425773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425773#issuecomment-3085736473
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out `autoPatchelf` can be used to dramatically simplify the `postFixup` hook.
I don't think it can get simpler than this... The PR is ready!
