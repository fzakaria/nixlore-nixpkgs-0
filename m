From: "frederictobiasc" <frederictobiasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [Backport release-26.05] traccar: 6.15.2 -> 6.17
Date: Mon, 16 Nov 2026 21:20:06 +0000
Message-ID: <588307.c6929702254@nixpkgs.nixlore.dev>
In-Reply-To: <588307@nixpkgs.nixlore.dev>
References: <588307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588307#issuecomment-6929702254
X-GitHub-Login: frederictobiasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The differences nixpkgs-commit-check bot complains about results from using `protobuf_33` as `protobuf_35` isn't  available in 26.05. 

Changing the protobuf version also requires updating the `deps.json` hence the changes.
