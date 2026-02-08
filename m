From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: calibre has a Path Traversal Leading to Arbitrary File Corruption and Code Execution
Date: Sun, 08 Feb 2026 03:34:09 +0000
Message-ID: <488052.c3866053047@nixpkgs.nixlore.dev>
In-Reply-To: <488052@nixpkgs.nixlore.dev>
References: <488052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/488052#issuecomment-3866053047
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NOTE: Calibre 9.0+ requires python 3.14+, so the fix will have to be backported. From the CVE, the fix is in https://github.com/kovidgoyal/calibre/commit/9484ea82c6ab226c18e6ca5aa000fa16de598726.
