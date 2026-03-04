From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgloader: Downgrade sbcl to 2.4.6 to fix build
Date: Wed, 04 Mar 2026 14:39:34 +0000
Message-ID: <496575.c3997964833@nixpkgs.nixlore.dev>
In-Reply-To: <496575@nixpkgs.nixlore.dev>
References: <496575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496575#issuecomment-3997964833
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This simply downgrades to the latest working available version. That is quite crude. Another option would be to bring back sbcl 2.5.10 as it is much newer - but I do definitely not know enough about lisp in nixpkgs to decide if this is sensible.
