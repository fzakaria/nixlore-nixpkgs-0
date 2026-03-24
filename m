From: "fabiob" <fabiob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mgccli: init at 0.61.2
Date: Tue, 24 Mar 2026 21:33:59 +0000
Message-ID: <500774.c4121560706@nixpkgs.nixlore.dev>
In-Reply-To: <500774@nixpkgs.nixlore.dev>
References: <500774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500774#issuecomment-4121560706
X-GitHub-Login: fabiob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review, @Knuspii . I've also took the time to read a little more about the conventions and modern approaches, so I also:

* Changed the `rec` for the modern `finalAttrs` approach;
* Added (and tested) `nix-update` as the update script on `passthru.updateScript`;
* Added a very simple test on `passthru.tests`.
