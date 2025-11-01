From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tmate,tmate-ssh-server: official servers are beeing shut down, codebase looks dormant
Date: Sat, 01 Nov 2025 10:16:29 +0000
Message-ID: <457502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/457502
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The official tmate Servers are beeing shut down and the maintainer says there is no longer time to maintain and to look at alternatives: https://github.com/tmate-io/tmate/issues/322#issuecomment-3141615708

## Support state

### tmate

The last tmate release is from around 6 years ago. In nixpkgs we've got the latest commit from the master branch. Still, it's over 3 years old.


### tmate-ssh-server

The last tmate-ssh-server release is from around 6 years ago. In nixpkgs we've got the latest commit from the master branch. Still, it's over 2 years old.


## Ideas for going forward

1. leave it as is. It's possible to use tmate and tmate-ssh-server independently. However with the code seemingly beeing abonded it only seems to be a question of time until there are unpatched issues. Also out of the box tmate won't be working which seems like a frustrating user experience.
2. Mark them as insecure but leave them in nixpkgs. That way it can be a conscious decision to run it.
3. Drop it. There are alternatives like upterm.
4. (Some path for going forwared which i'm missing)

Personally i would go with either 2 (and after some time 3) or 3 immediately.

Opening this issue to see what others are thinking.

## Maintainer pings

@ck3d (package)
@jlesquembre (server module)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/457502
