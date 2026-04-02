From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.skl2onnx: 1.19.1 -> 1.20.0
Date: Thu, 02 Apr 2026 09:28:27 +0000
Message-ID: <505944.c4175916918@nixpkgs.nixlore.dev>
In-Reply-To: <505944@nixpkgs.nixlore.dev>
References: <505944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505944#issuecomment-4175916918
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > #505958
> 
> Wouldn't this potentially lead to other issues in other packages? I've just pushed a commit where I override this parameter only for skl2onnx

package mentioned in comment is not in nixpkgs,

as for override only for ski2onnx, this is not possible within nixpkgs, because python modules propagate their dependencies

it can only be done in applications
