From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] python3Packages.inkex: Skip .inx file related tests
Date: Mon, 13 Oct 2025 03:29:58 +0000
Message-ID: <450599.c3395740390@nixpkgs.nixlore.dev>
In-Reply-To: <450599@nixpkgs.nixlore.dev>
References: <450599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450599#issuecomment-3395740390
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As mentioned by OP, these is just validation of the inx files. Unless we start patching the files, it should be sufficient to trust that upstream performed the checks.

**Edit:** [Reported](https://gitlab.com/inkscape/extensions/-/issues/617) for good measure.
