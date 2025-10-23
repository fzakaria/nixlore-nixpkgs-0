From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildDartApplication: add workspace-package-config.py
Date: Thu, 23 Oct 2025 21:37:51 +0000
Message-ID: <454169.r3372884835@nixpkgs.nixlore.dev>
In-Reply-To: <454169@nixpkgs.nixlore.dev>
References: <454169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454169#pullrequestreview-3372884835
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

👍 on the `protoc-gen-dart` changes.

Does not seem to have any effect on the recent breakages https://github.com/NixOS/nixpkgs/pull/448309 for `protoc-gen-dart@23.0.0`

Could not finish running nixpkgs-review-pr due to limited RAM (exceeded 26Gb).

This seems to cause some issues with some flutter related packages:

- flclash
- flet-client-flutter

(or they are broken in master, did not check)
