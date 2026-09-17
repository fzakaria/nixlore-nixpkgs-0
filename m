From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lego: 4.35.2 -> 5.4.1
Date: Thu, 17 Sep 2026 10:47:37 +0000
Message-ID: <539076.c5713092379@nixpkgs.nixlore.dev>
In-Reply-To: <539076@nixpkgs.nixlore.dev>
References: <539076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539076#issuecomment-5713092379
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why don't we support the [configuration file](https://go-acme.github.io/lego/references/ref-file/index.html)?

The need for configuration-file support was not raised before this PR was merged. For this update, I think it made sense to preserve the existing NixOS module behavior while moving from lego v4 to v5. Supporting the new configuration-file mode would be separate functionality. If there is interest in adding it, I think the module design would be better discussed in an issue before implementation.
