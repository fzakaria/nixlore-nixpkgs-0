From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gcc13 on aarch64-darwin
Date: Mon, 28 Sep 2026 08:33:48 +0000
Message-ID: <535569.c5866380977@nixpkgs.nixlore.dev>
In-Reply-To: <535569@nixpkgs.nixlore.dev>
References: <535569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535569#issuecomment-5866380977
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect that something in PR https://github.com/NixOS/nixpkgs/pull/522847 fixed it in 26.11+
At least the timing matches with unbreaking this build on 26.11 from the same error message.
