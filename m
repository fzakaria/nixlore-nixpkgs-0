From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wummel patool Gzip Extraction fileutil.py extract_gzip symlink
Date: Sun, 15 Nov 2026 13:27:22 +0000
Message-ID: <586129.c6895015061@nixpkgs.nixlore.dev>
In-Reply-To: <586129@nixpkgs.nixlore.dev>
References: <586129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/586129#issuecomment-6895015061
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fail to locate any fix, nor does the GHSA exist.
There also does not appear to have any fix.
Nor is there an "extract_gzip" in fileutil.py (there are three different implementation of them across 3 different file using 3 different library)
I’m starting to suspect this is a bogus CVE... I’ll open a ticket in patool’s issue tracker for more detail.
@
