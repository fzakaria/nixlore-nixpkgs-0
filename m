From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] invoiceplane: fix build
Date: Thu, 28 Aug 2025 21:27:14 +0000
Message-ID: <437512.c3234991517@nixpkgs.nixlore.dev>
In-Reply-To: <437512@nixpkgs.nixlore.dev>
References: <437512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437512#issuecomment-3234991517
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I did notice hash mis-matches on master at first, which got fixed after rebasing my PR to the latest commit on master. Maybe something in php build-support got fixed / changed there but not backported?
