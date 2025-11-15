From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_25.11_=E2=80=93_Feature_Freeze_&_Release_Blockers?=
Date: Sat, 15 Nov 2025 20:52:51 +0000
Message-ID: <444721.c3536878672@nixpkgs.nixlore.dev>
In-Reply-To: <444721@nixpkgs.nixlore.dev>
References: <444721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444721#issuecomment-3536878672
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I stumbled upon this failure of `python3.withPackages` which fails when evaluated with `--eval-system x86_64-linux` to check cross builds. I see this on my Mac using rosetta to check my contributions. That is definitely a niche use case, but I also cannot (yet) check if this maybe has a bigger impact.

As far as I can tell this was triggered by a quite recently merged pull request https://github.com/NixOS/nixpkgs/pull/442540 (October 19th), so maybe this finding has impact on 25.11.

Details of my investigation so far here: https://github.com/NixOS/nixpkgs/issues/461884

I have a pull request to resolve this issue. It does need someone to merge it though: https://github.com/NixOS/nixpkgs/pull/463106
