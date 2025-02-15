From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] Qubes packages (Its alive!)
Date: Sat, 15 Feb 2025 17:41:17 +0000
Message-ID: <341215.c2661019968@nixpkgs.nixlore.dev>
In-Reply-To: <341215@nixpkgs.nixlore.dev>
References: <341215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341215#issuecomment-2661019968
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do all of the qubes packages integrate well with nixos? I have used Qubes and there has been some jank because of the way it's got to do things

As far as dom0 goes, I haven't encountered any problems. I even have prototype of update daemon, which delivers updates from nixos cache to dom0 using updatevm.

However, I haven't worked with NixOS as TemplateVM, and I think there might be some problems with store.
