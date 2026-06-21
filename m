From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python313Packages.scipy
Date: Sun, 21 Jun 2026 12:40:25 +0000
Message-ID: <533557.c4762004626@nixpkgs.nixlore.dev>
In-Reply-To: <533557@nixpkgs.nixlore.dev>
References: <533557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/533557#issuecomment-4762004626
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey thanks for the report. Scipy in Nixpkgs goes through an update in #533691 , so maybe you'd like to check it when that PR reaches branch `master`. Independently of that, you should be able to open a PR against branch `master` (that will have 0 rebuilds) that will add these tests to the `disabledTests` list, with proper links to upstream and AMD websites.
