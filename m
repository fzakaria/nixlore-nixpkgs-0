From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: qtwebengine on darwin
Date: Mon, 08 Dec 2025 03:33:35 +0000
Message-ID: <433314.c3624483135@nixpkgs.nixlore.dev>
In-Reply-To: <433314@nixpkgs.nixlore.dev>
References: <433314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433314#issuecomment-3624483135
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am just upgrading to 25.11 from 25.5 and I still get a related error related to a bunch of CVEs . The patch above should be applied to 25.11 so maybe it's not fixed?
> 
> I'm still building with --impure so I can't reproduce right now but I'll come back to this with the relevant output

The patch doesn't fix CVE The patch fixes building problem when insecure packages are allowed
