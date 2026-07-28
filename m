From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.{natto-py,openepub,subtitle-parser}: init; lute3: init at 3.10.1
Date: Tue, 28 Jul 2026 19:17:05 +0000
Message-ID: <504804.rc3668513360@nixpkgs.nixlore.dev>
In-Reply-To: <504804.rc3007306877@nixpkgs.nixlore.dev>
References: <504804@nixpkgs.nixlore.dev> <504804.rc3007306877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504804#discussion_r3668513360
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openepub/default.nix b/pkgs/development/python-modules/openepub/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [ "openepub" ];
> +
> +  meta = {
> +    homepage = "https://github.com/sakolkar/openepub";
> +    changelog = "https://github.com/sakolkar/openepub/releases/tag/v${version}";
> +    description = "Python library to interact with EPUB files.";

Applied — dropped the trailing period. Also fixed the same problem on the other two: natto-py's description was a full lowercase sentence and lute3's ended in a period; they're now `Python binding to MeCab, the Japanese part-of-speech and morphological analyzer` and `Learn languages through reading`.
