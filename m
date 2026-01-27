From: "joseph-long" <joseph-long@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Tue, 27 Jan 2026 04:11:02 +0000
Message-ID: <446307.c3802995080@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-3802995080
X-GitHub-Login: joseph-long
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just that i was experimenting with the “add a fake but well formed yaml” workaround from that issue report i linked, and then I saw the same fake info in the log *after* I removed the folders to perform the test you requested (because i was actually removing a symlink). 

More experiments are required, but trying again and removing the private state dir as well didn’t fix everything. I will have to come back to it another day!
