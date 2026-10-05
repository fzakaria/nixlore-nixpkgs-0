From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark: use Lua 5.5
Date: Mon, 05 Oct 2026 15:50:18 +0000
Message-ID: <570528.c5997993001@nixpkgs.nixlore.dev>
In-Reply-To: <570528@nixpkgs.nixlore.dev>
References: <570528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570528#issuecomment-5997993001
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These failures are pre-existing. I rebuilt both Pyshark versions on aarch64-darwin at this PR’s head and its base, `73cefcbd085b914bdd43e161f61573311eb1aacc`. Both fail the same four test cases because `tshark -D` exits with status 13.

The `dissect-cobaltstrike` and `python-roborock` failures are blocked by Pyshark; their own tests did not run. This doesn’t appear to be a regression from the Lua change.
