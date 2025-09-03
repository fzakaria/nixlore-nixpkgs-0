From: "kqr" <kqr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] le: init at 1.16.8
Date: Wed, 03 Sep 2025 10:45:36 +0000
Message-ID: <439801.c3248714968@nixpkgs.nixlore.dev>
In-Reply-To: <439801@nixpkgs.nixlore.dev>
References: <439801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439801#issuecomment-3248714968
X-GitHub-Login: kqr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I may be having trouble interpreting the CONTRIBUTING.md here and appreciate guidance. It says

> To avoid having to download and build potentially many derivations, at the expense of using a potentially outdated version, you can base the branch off the commit of your NixOS installation

which I did, but then under branch conventions we also have

> Can the change be implemented the same way on the master and release branches? Yes: Use the master branch.

which suggests I should base the branch on master.

Is the implied workflow here to build the thing against nixos-25.05 and then rebase against master for the PR?
