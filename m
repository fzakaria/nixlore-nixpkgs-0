From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mtkclient: Init at 2.0.1/HEAD
Date: Wed, 15 Oct 2025 18:07:33 +0000
Message-ID: <447819.c3407677040@nixpkgs.nixlore.dev>
In-Reply-To: <447819@nixpkgs.nixlore.dev>
References: <447819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447819#issuecomment-3407677040
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> fwiw, duplicate of #432318

Perhaps we could merge the two together? I note yours doesn't install `udev` rules, or have distinct `propagatedBuildInputs`/`buildInputs`, which may affect `mtkclient`.

I think both MRs add something, but working together to merge them both would be beneficial.
