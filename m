From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strawberry: 1.2.21 -> 1.2.31
Date: Thu, 17 Sep 2026 22:25:44 +0000
Message-ID: <560021.c5722048873@nixpkgs.nixlore.dev>
In-Reply-To: <560021@nixpkgs.nixlore.dev>
References: <560021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560021#issuecomment-5722048873
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok I've added a note to the releaseTarball noting that when updating someone should check the apicredentials.h. The .tar.xz will update in lock-step with the main source, but hopefully the non-git-sourced file will be checked and since it's hash-locked we should be safe from any other injection.

The update script was very difficult to figure out, I found some examples doing similar things to this, if that looks bad/wrong please let me know I couldn't find another method that would update both different shas in my local testing though.
