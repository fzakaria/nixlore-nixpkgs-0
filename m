From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnxruntime: only set NIX_LDFLAGS on linux
Date: Fri, 23 Jan 2026 09:48:26 +0000
Message-ID: <482865.c3789375958@nixpkgs.nixlore.dev>
In-Reply-To: <482865@nixpkgs.nixlore.dev>
References: <482865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482865#issuecomment-3789375958
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~Again, these extra linker flags shouldn't be needed in the onnxruntime package anymore. Please try removing them, leaving the flags in the python package.~

Edit: sorry, just saw your reply in #482435
