From: "AdrielVelazquez" <AdrielVelazquez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] antigravity-cli: Update to 1.0.3 and adding additonal maintainer
Date: Wed, 27 May 2026 16:34:38 +0000
Message-ID: <524900.c4556548323@nixpkgs.nixlore.dev>
In-Reply-To: <524900@nixpkgs.nixlore.dev>
References: <524900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524900#issuecomment-4556548323
X-GitHub-Login: AdrielVelazquez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@u3kkasha These are great questions. 

For some more complex packages it becomes tedious, especially if upstream drastically changes how you build from source. 

For this specific package it's quite easy, I'm currently setting up a github action on my fork to auto create the PR whenever `curl https://storage.googleapis.com/antigravity-public/antigravity-cli/latest` changes versions.
