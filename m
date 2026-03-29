From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] various: gnome-circle 2026-03-14 updates
Date: Sun, 29 Mar 2026 10:22:51 +0000
Message-ID: <499900.c4149860282@nixpkgs.nixlore.dev>
In-Reply-To: <499900@nixpkgs.nixlore.dev>
References: <499900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499900#issuecomment-4149860282
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-499900-to-release-25.11 origin/release-25.11
cd .worktree/backport-499900-to-release-25.11
git switch --create backport-499900-to-release-25.11
git cherry-pick -x 801b53e830459a674920ce07850564e90cdf4795 cd366c7dfec135de203ee33fb718c9eff412c595 0bd1dea6064da9936f9148a3575f6fe9e8db8d08 bbba12295a9975d8fc441e920e3121d66168cae6 9623891402dbf9c609d814edf9bd6cc2c4078908 4d8d526c987f3dc66b62572fd6b53aedff413360 34f04df716b2894fb8cb15f4bebc1e24bb484dab e1c8a65c0304d83d3914451d44ec764f4713c3dc 098713dbc3ef4959580027d7cbbe4d47ae1ad4c9 51ce18311212689ab49ad793894d2ee962e6d43e 795598af7cb3f338d3d635ca0fab8b4eec9596da 6fd8510460f67daa1feabd5d52f89dbfb5a41363 fe0d85dce10c7ad87b7bf2b9900ea5ea16e76538 75e92bc553fc223c77cd973d9eee1e104f9ce61d 364e901ad30561e0190dfc8b9e082e8098d4aa68 571c4024fbc2ee5416203b37cb0bb1ee58e66e0f
```
