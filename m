From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nvbroadcast: init at 1.5.2
Date: Fri, 13 Nov 2026 17:17:02 +0000
Message-ID: <538136.r5895168024@nixpkgs.nixlore.dev>
In-Reply-To: <538136@nixpkgs.nixlore.dev>
References: <538136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538136#pullrequestreview-5895168024
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We must split this up. I would suggest we first try to get the package in and then the module and nixos test.

If we really require so many version pins and patches, then it might not be a good fit for nixpkgs. Can we avoid some of them and reduce the amount of custom things we need to do?
