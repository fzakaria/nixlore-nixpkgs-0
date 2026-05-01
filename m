From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Drop `resholve` to unblock Python 2.7 removal
Date: Fri, 01 May 2026 04:31:31 +0000
Message-ID: <515180.c4357817439@nixpkgs.nixlore.dev>
In-Reply-To: <515180@nixpkgs.nixlore.dev>
References: <515180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515180#issuecomment-4357817439
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

resholve continually protects against new dependencies creeping in uncaught on every version update, left to end users to discover. Any makeWrapper approach can only be correct at some point in time. 

makeWrapper is also useless for sourced/sourceable shell libraries. (Edit: as, for example, in shunit2)

If this succeeds you can go ahead and remove me as maintainer of all shell/bash packages; I'm not going to maintain them with a hand axe or field complaints from users about runtime breaks as dependencies shift unnoticed.
