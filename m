From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.{qscintilla,pyqt6-qscintilla}: update attribute name and pname to match python metadata
Date: Fri, 31 Jul 2026 08:10:50 +0000
Message-ID: <544955.rc3689009168@nixpkgs.nixlore.dev>
In-Reply-To: <544955.rc3683569654@nixpkgs.nixlore.dev>
References: <544955@nixpkgs.nixlore.dev> <544955.rc3683569654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544955#discussion_r3689009168
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -586,6 +574,8 @@ mapAliases {
>    qiskit-ignis = throw "qiskit-ignis has been removed, since it was deprecated upstream"; # added 2025-09-13
>    qiskit-terra = throw "qiskit-terra has been removed, since it was deprecated upstream."; # added 2025-09-13
>    qnap-qsw = throw "'qnap-qsw' has been replaced by 'aioqsw'"; # added 2025-12-17
> +  qscintilla-qt5 = throw "'qscintilla-qt5' has been renamed to/replaced by 'qscintilla'"; # added 2026-07-24
> +  qscintilla-qt6 = throw "'qscintilla-qt6' has been renamed to/replaced by 'pyqt6-qscintilla'"; # added 2026-07-24

`throw` replaced with `warnAlias` in 9b1877f8949d01b0f719665fef86b7dce5aef2a9 .
