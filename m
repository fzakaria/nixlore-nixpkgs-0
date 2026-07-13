From: "HeinzNepe" <HeinzNepe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: use previous (25.11) UIDs for gdm-greeter-N users
Date: Mon, 13 Jul 2026 20:10:31 +0000
Message-ID: <525968.c4962232640@nixpkgs.nixlore.dev>
In-Reply-To: <525968@nixpkgs.nixlore.dev>
References: <525968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525968#issuecomment-4962232640
X-GitHub-Login: HeinzNepe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My two cents is to just keep the current UIDs. With every day that passes, more and more people install/upgrade systems with the current state of the package. 

And while not ideal, i think it better to let the people who are upgrading from older branches to the new 26.05 branch fix any conflicts the new branch may have, instead of putting a breaking change on the 26.05 branch. 

> A brief comment would probably have avoided this issue. Let's add one now, to avoid it happening again in a future refactor.

And as suggested by @MattSturgeon, maybe adding a comment to make sure it doesn't happen again
