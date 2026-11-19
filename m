From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: brave, brave-origin: CI does not request maintainers as reviewers by default
Date: Thu, 19 Nov 2026 14:52:29 +0000
Message-ID: <590481.c7012649519@nixpkgs.nixlore.dev>
In-Reply-To: <590481@nixpkgs.nixlore.dev>
References: <590481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/590481#issuecomment-7012649519
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

review requests are not always reliable outside of by-name. the brave maintainers should add themselves to `ci/OWNERS`, which is much more reliable.

a line like
```
/pkgs/applications/networking/browsers/brave @buckley310 @bachp @JeffLabonte @uskudnik @rachalaraj
```
would do, i believe
