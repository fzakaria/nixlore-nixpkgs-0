From: "tomrfitz" <tomrfitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anki: fix darwin build, add missing platform wheels
Date: Tue, 17 Mar 2026 19:10:21 +0000
Message-ID: <499992.c4077381085@nixpkgs.nixlore.dev>
In-Reply-To: <499992@nixpkgs.nixlore.dev>
References: <499992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499992#issuecomment-4077381085
X-GitHub-Login: tomrfitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed again with the two suggested changes:
- `anki-audio`: use `lib.getExe` and `ln -s` instead of `cp`
- `anki-mac-helper`: use `"${finalAttrs.src.name}/ ..."` instead of `"source/ ..."`

Open to feedback regarding where to pin `anki-mac-helper`.
