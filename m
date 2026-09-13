From: "lunagl" <lunagl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tpm2: small improvements
Date: Sun, 13 Sep 2026 07:55:10 +0000
Message-ID: <562338.c5652069241@nixpkgs.nixlore.dev>
In-Reply-To: <562338@nixpkgs.nixlore.dev>
References: <562338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562338#issuecomment-5652069241
X-GitHub-Login: lunagl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lschuermann the individual commit messages contain a short explanation, plus of course the comment I added. Let me know if anything is unclear, then I'll expand on that.

Regarding the log dir permissions, you are correct. As mentioned in the commit message, this is in line with upstream. My understanding was that otherwise nobody (apart from `tssUser`, aka root/tss) would be able to write logs. Does that make sense, or am I missing something about how tss and its logging work?
