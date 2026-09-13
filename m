From: "GabrielDougherty" <GabrielDougherty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zmx: add integration tests and versionCheckHook
Date: Sun, 13 Sep 2026 20:25:22 +0000
Message-ID: <562659.c5655892805@nixpkgs.nixlore.dev>
In-Reply-To: <562659@nixpkgs.nixlore.dev>
References: <562659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562659#issuecomment-5655892805
X-GitHub-Login: GabrielDougherty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Edit: this PR is human authored now. I preserve below for reference

---------
To add some color to my process/motivation here, I wanted an easier way to run tests than just manually using zmx inside of nixpkgs-review. I read our contributor policy and documents around adding tests, and got help from AI with the particular syntax of nix expressions. According to our docs these tests should be running on PR build but not during the main builds, so this would save me time on manually verifying each point release. You could argue that you don't need to manually verify each time but I really want the best experience for downstream users of zmx 😃 

tl;dr this PR was not brr claude go
