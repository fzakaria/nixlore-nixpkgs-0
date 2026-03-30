From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unityhub: add p7zip as dependency to allow Unity Hub to extract Windows Build Support
Date: Mon, 30 Mar 2026 04:45:23 +0000
Message-ID: <500431.c4152138905@nixpkgs.nixlore.dev>
In-Reply-To: <500431@nixpkgs.nixlore.dev>
References: <500431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500431#issuecomment-4152138905
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yeah, im def down for p7zip, though maybe it should be in `targetPkgs`. Not sure if that distinction is still important tho anyways.

regarding old unity version, I'm still split. gconf is the main one that im worried about, it did break the package previously. Its removal seems to have stalled tho at some point... https://github.com/NixOS/nixpkgs/issues/39976 and it will definitely break once python312 is removed, see https://github.com/NixOS/nixpkgs/issues/413845, which is still for a while but a definite end date.
