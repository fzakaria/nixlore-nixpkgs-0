From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swt: 4.34 -> 4.41
Date: Wed, 21 Oct 2026 23:01:45 +0000
Message-ID: <482179.c6328476489@nixpkgs.nixlore.dev>
In-Reply-To: <482179@nixpkgs.nixlore.dev>
References: <482179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482179#issuecomment-6328476489
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes.  I launched the four packages that build against it, biglybt, dataexplorer, ipscan and tuxguitar, with swt 4.41 on x86_64-linux, and each started and showed its main window.  ipscan logs an `InaccessibleObjectException` for `java.net` at startup, but it does the same with swt 4.34.
