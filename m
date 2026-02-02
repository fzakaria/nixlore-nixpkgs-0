From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mailpit: fix build on aarch64-linux
Date: Mon, 02 Feb 2026 12:24:38 +0000
Message-ID: <486143.c3834815391@nixpkgs.nixlore.dev>
In-Reply-To: <486143@nixpkgs.nixlore.dev>
References: <486143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486143#issuecomment-3834815391
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why?

I think we can leave it enabled, then the user will see that a new version of the tool they are using is available, Then they can look for the whether the new version is available from nixpkgs and update their system/flake to get it or create a new version bump pr in nixpkgs themselves etc.

It's useful information for the user which is why the feature exists in the tool. (i.e. mailpit, fresh-editor, npm cli etc.)

Disabling it, just so we can use versionCheckHook for eg. is not worth it. when we can re-create the behavior of versionCheckHook. Like I did.
