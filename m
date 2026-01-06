From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pdf-parser: python version changes unexpectedly
Date: Tue, 06 Jan 2026 20:04:39 +0000
Message-ID: <477525.c3716126608@nixpkgs.nixlore.dev>
In-Reply-To: <477525@nixpkgs.nixlore.dev>
References: <477525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477525#issuecomment-3716126608
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i suspect this is due to a naughty package in the transitive build closure of pdf-parser putting `python3` in `propagatedBuildInputs`
