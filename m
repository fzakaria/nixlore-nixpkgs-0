From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages: Migrate to rocm-systems/rocm-libraries monorepos
Date: Tue, 07 Apr 2026 08:32:59 +0000
Message-ID: <500021.c4197637697@nixpkgs.nixlore.dev>
In-Reply-To: <500021@nixpkgs.nixlore.dev>
References: <500021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500021#issuecomment-4197637697
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thanks for your contribution and sorry for the slow response (the current version of this PR looks much better to me than the first one).
The last rocm update changed most (all?) checkouts to use a sparse checkout of the monorepo.
The approach taken there seems quite nice to me as it needs fewer lines of code and only relies on generic infrastructure, which keeps it easy to understand.
