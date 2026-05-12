From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustfs: init at 1.0.0-alpha.94
Date: Tue, 12 May 2026 14:46:35 +0000
Message-ID: <516598.c4431679873@nixpkgs.nixlore.dev>
In-Reply-To: <516598@nixpkgs.nixlore.dev>
References: <516598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516598#issuecomment-4431679873
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The darwin issue seems to be related to the binding of a port ([see logs](https://github.com/SkohTV/nixpkgs-review-gha/actions/runs/25702298489/job/75464877779#step:6:3143))
Maybe `  __darwinAllowLocalNetworking = true;` could solve this ?
###### I don't have access to darwin machines to test it
