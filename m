From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nono: 0.5.0 -> 0.35.0
Date: Tue, 14 Apr 2026 16:49:18 +0000
Message-ID: <509106.c4245660977@nixpkgs.nixlore.dev>
In-Reply-To: <509106@nixpkgs.nixlore.dev>
References: <509106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509106#issuecomment-4245660977
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for giving this update a shot. :rocket:
Since there's been another update I've added it here and squashed it in.

Based on the errors with darwin `writableTmpDirAsHomeHook` might be enough to allow the tests to pass. That's also been added.
I'll run a darwin build via nixpkgs review on GHA now :)
