From: "DewJunkie" <DewJunkie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Update citrix workspace version
Date: Sun, 03 May 2026 12:44:43 +0000
Message-ID: <516089.c4366198458@nixpkgs.nixlore.dev>
In-Reply-To: <516089@nixpkgs.nixlore.dev>
References: <516089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516089#issuecomment-4366198458
X-GitHub-Login: DewJunkie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure how to run nixpkgs-review and have it check things that are marked as broken, also I'm not yet confortable enough with nix to mark this package as not broken

I made this PR, because I was hoping that this version would enable super passthrough to the guest, which the release notes say it does, but I have not yet observed.

I do believe there is likely still broken functionality in this release
https://github.com/NixOS/nixpkgs/pull/516089/changes#diff-bd010f3c43ff2cbd6b30824e2bd77e21ce2f8d11768ef57a594574e8794bcdf2R345
however, I have not yet found it to be broken, it works for my use case
