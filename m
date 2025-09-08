From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ocamlPackages.conan: init at 0.0.6
Date: Mon, 08 Sep 2025 11:16:51 +0000
Message-ID: <441127.c3265821062@nixpkgs.nixlore.dev>
In-Reply-To: <441127@nixpkgs.nixlore.dev>
References: <441127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441127#issuecomment-3265821062
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is annoying for me personally, as it makes it slightly less convenient to run [nixpkgs-review-gha](https://github.com/Defelo/nixpkgs-review-gha) for testing the build on multiple platforms. \
> _(cc @Defelo: maybe we shouldn't always disable the `shortcut.js` button for zero-rebuild PRs, so that I can (e.g.) run with `--package ocamlPackages`?)_

You should still be able to click the button, only the style is changed if there are no rebuilds. But I agree it's inconvenient that you still have to manually re-enable all the systems in the workflow dispatch dialog. Maybe we shouldn't disable them if there are no rebuilds at all, only if there are no rebuilds on either Linux or Darwin.
