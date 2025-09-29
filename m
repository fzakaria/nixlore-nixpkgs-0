From: "josh" <josh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: patch getopt path at build time
Date: Mon, 29 Sep 2025 16:56:13 +0000
Message-ID: <440224.c3348060564@nixpkgs.nixlore.dev>
In-Reply-To: <440224@nixpkgs.nixlore.dev>
References: <440224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440224#issuecomment-3348060564
X-GitHub-Login: josh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tweaked the grep flags as suggested.

The primary `ceph-osd-prestart.sh` script used by the osd service is the one I encountered. What is nice is that the existing ceph NixOS vm tests excerise this path. I can confirm there will be a test failure there starting a osd if getopt isn’t patched correctly. Thanks to whoever wrote those!
