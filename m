From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: go: go build with 1.25 no longer static
Date: Mon, 03 Nov 2025 18:09:09 +0000
Message-ID: <456953.c3481855565@nixpkgs.nixlore.dev>
In-Reply-To: <456953@nixpkgs.nixlore.dev>
References: <456953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456953#issuecomment-3481855565
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah that's the cause. To me this is working as expected, but it might not be ok.  
Is it a common practice to rely on go binaries built with nixpkgs go being entirely self contained like this?

Setting `buildmode=exe` may work to restore the previous behavior for your usecase, haven't confirmed.
