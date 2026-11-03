From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] various: fix builds and unbreak on darwin
Date: Tue, 03 Nov 2026 08:08:32 +0000
Message-ID: <581583.c6598573214@nixpkgs.nixlore.dev>
In-Reply-To: <581583@nixpkgs.nixlore.dev>
References: <581583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581583#issuecomment-6598573214
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you document this in a new issue, including instructions for how to reproduce? It would be good to get community input.

Thank you for sharing some examples where you've helped with Darwin. We need all the help we can get.

FYI I've been maintaining actively for four years with a strong emphasis on Darwin. @pbsds knows me as well.

To be honest, the 150 packages that appear to be false positives are all "long tail" packages. They may be better off dropped.
