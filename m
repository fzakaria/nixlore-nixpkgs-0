From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/moonshine: init
Date: Wed, 22 Jul 2026 14:10:52 +0000
Message-ID: <544393.r4755190969@nixpkgs.nixlore.dev>
In-Reply-To: <544393@nixpkgs.nixlore.dev>
References: <544393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544393#pullrequestreview-4755190969
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for packaging this!

- This may be annoying, but please separate into three separate commits: add maintainer, add package, add module.
- Please consider adding `versionCheckHook` to the package. You can grep around the repo to find lots of examples. (Don't forget to add `doInstallCheck = true;` as well)
