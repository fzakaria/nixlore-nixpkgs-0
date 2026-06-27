From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esphome-device-builder: init at 1.6.1
Date: Sat, 27 Jun 2026 22:40:17 +0000
Message-ID: <535285.c4822521949@nixpkgs.nixlore.dev>
In-Reply-To: <535285@nixpkgs.nixlore.dev>
References: <535285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535285#issuecomment-4822521949
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 So after figuring out that #535642 was in fact a mistake on my part, the only remaining additions not *directly* involved with the migration are the following:
- Adding the  `esphome` import check.
  I'm against moving the import check to another commit as it is directly related to making esphome available as a Python module itself, as the import check only makes sense for a Python package (not an application).
- Adding the `canExecute` check. Added as a separate commit.
- Adding myself as maintainer. Added as a separate commit.
