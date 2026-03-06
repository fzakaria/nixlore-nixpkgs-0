From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdecor: fix build on FreeBSD
Date: Fri, 06 Mar 2026 07:08:10 +0000
Message-ID: <492521.c4009999900@nixpkgs.nixlore.dev>
In-Reply-To: <492521@nixpkgs.nixlore.dev>
References: <492521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492521#issuecomment-4009999900
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Darwin checks had been waiting for two days, but this package doesn't even list darwin as a platform.

Auto-merge does not wait for the ofborg checks, this was just github randomly being stuck, this can generly be fix by retriggering ci.
