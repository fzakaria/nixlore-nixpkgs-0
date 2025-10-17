From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Question: how to handle 'external' dependencies?
Date: Fri, 17 Oct 2025 17:55:34 +0000
Message-ID: <452721.c3416536466@nixpkgs.nixlore.dev>
In-Reply-To: <452721@nixpkgs.nixlore.dev>
References: <452721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/452721#issuecomment-3416536466
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think patching is best because otherwise it's easy to accidentally have something only in `nativeCheckInputs`. For shell scripts resholve should be used.
